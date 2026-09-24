//
//  LocationManager.swift
//  GrLeaf
//
//  Created by belal medhat on 21/09/2026.
//


import CoreLocation
import MapKit


@MainActor
protocol LocationManager: Sendable {
    func requestLocation() async throws -> CLLocation
    var isAuthorized: Bool { get }
    func requestCountry() async throws -> String
}

enum LocationError: Error {
    case authorizationRequired
    case permissionDenied
    case permissionRestricted
    case unableToDetermineLocation
}

@MainActor
final class LocationManagerImpl: NSObject, LocationManager {
    
    private let manager = CLLocationManager()
    
    override init() {
        super.init()
        
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
    }
    
    var isAuthorized: Bool {
        switch manager.authorizationStatus {
        case .authorizedAlways, .authorizedWhenInUse:
            true
        default:
            false
        }
    }
    
    private func requestAuthorization() async throws {
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            return
        case .denied:
            throw LocationError.permissionDenied
        case .restricted:
            throw LocationError.permissionRestricted
        case .notDetermined:
            try await withCheckedThrowingContinuation { continuation in
                authorizationContinuation = continuation
                manager.requestWhenInUseAuthorization()
            }
        @unknown default:
            throw LocationError.permissionRestricted
        }
    }
    
    func requestLocation() async throws -> CLLocation {
        
        try await requestAuthorization()
        
        return try await withCheckedThrowingContinuation { continuation in
            
            manager.requestLocation()
            
            self.locationContinuation = continuation
        }
    }
    
    private var authorizationContinuation: CheckedContinuation<Void, Error>?
    private var locationContinuation: CheckedContinuation<CLLocation, Error>?
}
extension LocationManagerImpl: CLLocationManagerDelegate {
    
    func locationManagerDidChangeAuthorization(
        _ manager: CLLocationManager
    ) {
        guard let continuation = authorizationContinuation else { return }
        
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            authorizationContinuation = nil
            continuation.resume()
        case .denied:
            authorizationContinuation = nil
            continuation.resume(throwing: LocationError.permissionDenied)
        case .restricted:
            authorizationContinuation = nil
            continuation.resume(throwing: LocationError.permissionRestricted)
        case .notDetermined:
            return
        @unknown default:
            authorizationContinuation = nil
            continuation.resume(throwing: LocationError.permissionRestricted)
        }
    }
    
    func locationManager(
        _ manager: CLLocationManager,
        didUpdateLocations locations: [CLLocation]
    ) {
        guard let location = locations.last else {
            locationContinuation?.resume(
                throwing: LocationError.unableToDetermineLocation
            )
            
            locationContinuation = nil
            return
        }
        
        locationContinuation?.resume(returning: location)
        locationContinuation = nil
    }
    
    func locationManager(
        _ manager: CLLocationManager,
        didFailWithError error: Error
    ) {
        locationContinuation?.resume(throwing: error)
        locationContinuation = nil
    }
    
    func requestCountry() async throws -> String {
        let location = try await requestLocation()
        guard let request = MKReverseGeocodingRequest(location: location) else {
            throw LocationError.unableToDetermineLocation
        }
        let mapItems = try await request.mapItems
        guard let countryCode = mapItems.first?.addressRepresentations?.region?.identifier else {
            throw LocationError.unableToDetermineLocation
        }
        return countryCode
    }
}
