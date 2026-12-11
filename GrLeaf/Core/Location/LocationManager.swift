//
//  LocationManager.swift
//  GrLeaf
//
//  Created by Belal Medhat on 21/09/2026.
//

import CoreLocation
import Foundation

// MARK: - Protocol

@MainActor

protocol LocationManager: Sendable {

    var authorizationStatus: CLAuthorizationStatus { get }
    var isAuthorized: Bool { get }

    func requestAuthorization() async throws
    func requestLocation() async throws -> CLLocation
}

// MARK: - Errors

enum LocationError: LocalizedError {

    case authorizationRequired
    case permissionDenied
    case permissionRestricted
    case unableToDetermineLocation
    case locationUnavailable
    case requestInProgress

    var errorDescription: String? {
        switch self {
        case .authorizationRequired:
            "Location permission is required."

        case .permissionDenied:
            "Location permission was denied."

        case .permissionRestricted:
            "Location permission is restricted."

        case .unableToDetermineLocation:
            "Unable to determine your location."

        case .locationUnavailable:
            "Your current location is unavailable."

        case .requestInProgress:
            "A location request is already in progress."
        }
    }
}

// MARK: - Implementation

@MainActor
@Observable
final class LocationManagerImpl: NSObject, LocationManager {

    private let manager: CLLocationManager

    private var locationContinuation:
        CheckedContinuation<CLLocation, Error>?

    private var authorizationContinuation:
        CheckedContinuation<Void, Error>?

    // MARK: - Initialization

    override init() {
        manager = CLLocationManager()
        authorizationStatus = manager.authorizationStatus

        super.init()

        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyKilometer
        }

    // MARK: - Authorization

    private(set) var authorizationStatus: CLAuthorizationStatus

    var isAuthorized: Bool {
        switch authorizationStatus {
        case .authorizedAlways,
             .authorizedWhenInUse:
            true

        default:
            false
        }
    }

    func requestAuthorization() async throws {

        switch authorizationStatus {

        case .authorizedAlways,
             .authorizedWhenInUse:

            return

        case .notDetermined:

            try await withCheckedThrowingContinuation { continuation in

                authorizationContinuation = continuation

                manager.requestWhenInUseAuthorization()
            }

        case .denied:

            throw LocationError.permissionDenied

        case .restricted:

            throw LocationError.permissionRestricted

        @unknown default:

            throw LocationError.permissionRestricted
        }
    }

    // MARK: - Location

    func requestLocation() async throws -> CLLocation {

        guard isAuthorized else {
            throw LocationError.authorizationRequired
        }

        guard locationContinuation == nil else {
            throw LocationError.requestInProgress
        }

        return try await withCheckedThrowingContinuation { continuation in

            locationContinuation = continuation

            manager.requestLocation()
        }
    }

    // MARK: - Private Helpers

    private func finishLocationRequest(
        with result: Result<CLLocation, Error>
    ) {

        guard let continuation = locationContinuation else {
            return
        }

        locationContinuation = nil

        switch result {

        case .success(let location):
            continuation.resume(returning: location)

        case .failure(let error):
            continuation.resume(throwing: error)
        }
    }
}

// MARK: - CLLocationManagerDelegate

extension LocationManagerImpl: CLLocationManagerDelegate {

    func locationManagerDidChangeAuthorization(
        _ manager: CLLocationManager
    ) {
        self.authorizationStatus = manager.authorizationStatus

        guard let continuation = authorizationContinuation else {
            return
        }

        switch manager.authorizationStatus {

        case .authorizedAlways,
             .authorizedWhenInUse:

            authorizationContinuation = nil
            continuation.resume()

        case .denied:

            authorizationContinuation = nil
            continuation.resume(
                throwing: LocationError.permissionDenied
            )

        case .restricted:

            authorizationContinuation = nil
            continuation.resume(
                throwing: LocationError.permissionRestricted
            )

        case .notDetermined:

            break

        @unknown default:

            authorizationContinuation = nil
            continuation.resume(
                throwing: LocationError.permissionRestricted
            )
        }
    }

    func locationManager(
        _ manager: CLLocationManager,
        didUpdateLocations locations: [CLLocation]
    ) {

        guard let location = locations
            .filter({ $0.horizontalAccuracy >= 0 })
            .min(by: {
                $0.horizontalAccuracy < $1.horizontalAccuracy
            })
        else {

            finishLocationRequest(
                with: .failure(
                    LocationError.unableToDetermineLocation
                )
            )

            return
        }

        finishLocationRequest(
            with: .success(location)
        )
    }

    func locationManager(
        _ manager: CLLocationManager,
        didFailWithError error: Error
    ) {

        if let locationError = error as? CLError {

            switch locationError.code {

            case .denied:

                finishLocationRequest(
                    with: .failure(
                        LocationError.permissionDenied
                    )
                )

            case .locationUnknown:

                finishLocationRequest(
                    with: .failure(
                        LocationError.locationUnavailable
                    )
                )

            default:

                finishLocationRequest(
                    with: .failure(locationError)
                )
            }

            return
        }

        finishLocationRequest(
            with: .failure(error)
        )
    }
}
