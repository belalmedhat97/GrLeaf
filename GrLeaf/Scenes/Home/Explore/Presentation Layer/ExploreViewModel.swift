//
//  ExploreViewModel.swift
//  GrLeaf
//
//  Created by Belal Medhat on 07/09/2026.
//

import Foundation
import UIComponentsKit
import SwiftUI
import MapKit

@MainActor
@Observable
final class ExploreViewModel {
    
    // MARK: - Properties
    
    var exploreInformation: ExplorePageModel
    
    private let dependencies: ExploreDependencies
    var router: MainTabViewRouter
    private var lastAuthorizationStatus: CLAuthorizationStatus
    var alert: UIAppAlert?
    
    // MARK: - Initialization
    
    init(_ dependencies: ExploreDependencies) {
        self.dependencies = dependencies
        self.router = dependencies.router
        self.lastAuthorizationStatus =
        dependencies.locationManager.authorizationStatus
        exploreInformation = .init(
            familyState: .loading,
            genusState: .loading,
            distributionsState: .loading,
            continentState: .loading
        )
        
    }

    func handleSelection(_ selection: ExploreSelection) {
        switch selection {
        case .plant(let plant):
            router.pushExplore(.plantDetails(String(plant.id)))
        case .genus(let genus):
            let identifier = genus.slug.isEmpty ? genus.genusName : genus.slug
            router.pushExplore(.genusDetails(identifier))
        case .family(let family):
            let info = FamilyInfoScreenModel(
                id: String(family.id),
                name: family.name,
                slug: family.slug,
                division: family.division
            )
            router.pushExplore(.familyDetails(info))
        case .continent(let continent):
            router.pushExplore(.continentDetails(continent))
        }
    }

    func handleSeeAll(_ section: ExploreSection) {
        let type: SeeAllPageType
        switch section {
        case .plants:
            type = .plant
        case .genera:
            type = .genus
        case .families:
            type = .family
        case .continents:
            type = .continent
        }

        router.pushExplore(.seeAll(type))
    }
    
    // MARK: - Families
    
    private func loadFamiliesSection() async {
        
        do {
            let specificPage = Int.random(in: 1...35)
            
            let response = try await dependencies.seeAllUseCase.getFamilies(
                query: .init(page: specificPage)
            )
            
            let cards = dependencies.uiMapper.mapFamilies(
                response.data
            )
            
            let header = dependencies.uiMapper.mapSectionHeader(
                .families(response.total)
            )
            
            exploreInformation.familyState = .loaded(
                .init(
                    header: header,
                    items: cards
                )
            )
            
        } catch let error {
            
            exploreInformation.familyState = .failed(
                dependencies.uiMapper.mapError(
                    error.localizedDescription
                )
            )
        }
    }
    
    // MARK: - Genera
    
    private func loadGenusSection() async {
        
        do {
            let weekOfYear = Calendar.current.component(
                .weekOfYear,
                from: Date()
            )
            
            let response = try await dependencies.genusUseCase.getGenuses(
                query: .init(page: weekOfYear)
            )
            
            let cards = dependencies.uiMapper.mapGenus(
                response.data
            )
            
            let header = dependencies.uiMapper.mapSectionHeader(
                .genus(response.total)
            )
            
            exploreInformation.genusState = .loaded(
                .init(
                    header: header,
                    items: cards
                )
            )
            
        } catch let error {
            
            exploreInformation.genusState = .failed(
                dependencies.uiMapper.mapError(
                    error.localizedDescription
                )
            )
        }
    }
    
    // MARK: - Plants
    
    private func loadPlantSection() async {
        let status = dependencies.locationManager.authorizationStatus
        lastAuthorizationStatus = status
        switch status {
        case .authorizedAlways,
                .authorizedWhenInUse:
            await loadPlants()
        default:
            exploreInformation.distributionsState = .loaded(
                .disabled(
                    showLocationCard()
                )
            )
            
        }
    }
    private func loadPlants() async {
        exploreInformation.distributionsState = .loading
        
        do {
            let location = try await dependencies.locationManager
                .requestLocation()
            
            let region = await dependencies.tdwgResolver
                .resolve(location: location)
            
            guard let region else {
                throw LocationError.unableToDetermineLocation
            }
            
            guard let countryCode = region.level3Code else { return }
            
            let response = try await dependencies.seeAllUseCase
                .getPlantsByDistribution(
                    zone: countryCode,
                    query: .init(page: 1)
                )
            
            let cards = dependencies.uiMapper.mapPlants(
                response.plants
            )
            
            let header = dependencies.uiMapper.mapSectionHeader(
                .plants(response.total)
            )
            
            exploreInformation.distributionsState = .loaded(
                .enabled(
                    .init(
                        header: header,
                        items: cards
                    )
                )
            )
            
        } catch LocationError.permissionDenied,
                LocationError.permissionRestricted {
            
            showSettingsAlert()
            
        } catch {
            
            exploreInformation.distributionsState = .failed(
                dependencies.uiMapper.mapError(
                    error.localizedDescription
                )
            )
        }
    }
    
    private func loadContinents() {
        let header = dependencies.uiMapper.mapSectionHeader(.continents)
        exploreInformation.continentState = .loaded(
            .init(
                header: header,
                items: Continent.allCases
            )
        )
    }
    
    // MARK: - Screen
    
    func loadScreen() async {
        guard !exploreInformation.isContentLoaded else {
            return
        }
        
        guard !Task.isCancelled else {
            return
        }

        await loadContent()
    }

    func refreshContent() async {
        await loadContent()
    }

    private func loadContent() async {
        await withTaskGroup(of: Void.self) { group in
            
            group.addTask { [weak self] in
                await self?.loadFamiliesSection()
            }
            
            group.addTask { [weak self] in
                await self?.loadPlantSection()
            }
            
            group.addTask { [weak self] in
                await self?.loadGenusSection()
            }

            group.addTask { [weak self] in
                await self?.loadContinents()
            }
        }
    }
    
    // MARK: - Location Card
    
    private func showLocationCard() -> LocationCardModel {
        
        dependencies.uiMapper.mapLocationCard { [weak self] in
            
            guard let self else {
                return
            }
            
            Task {
                await self.requestLocation()
            }
        }
    }
    
    // MARK: - Request Location
    
    private func requestLocation() async {
        do {
            try await dependencies.locationManager.requestAuthorization()
            lastAuthorizationStatus =
                        dependencies.locationManager.authorizationStatus
            await loadPlants()
            
        } catch LocationError.permissionDenied,
                LocationError.permissionRestricted {
            showSettingsAlert()
        } catch {
            exploreInformation.distributionsState = .failed(
                dependencies.uiMapper.mapError(
                    error.localizedDescription
                )
            )
        }
    }
        
    // MARK: - Settings
    
    private func openSettings() {
        
        guard let url = URL(
            string: UIApplication.openSettingsURLString
        ) else {
            return
        }
        
        UIApplication.shared.open(url)
    }
    
    private func showSettingsAlert() {
        
        alert = dependencies.uiMapper.mapAlert { [weak self] in
            self?.openSettings()
        }
    }
    
    func refreshLocationState() async {
        let currentStatus =
            dependencies.locationManager.authorizationStatus

        guard currentStatus != lastAuthorizationStatus else {
            return
        }

        lastAuthorizationStatus = currentStatus

        switch currentStatus {
        case .authorizedAlways,
             .authorizedWhenInUse:

            await loadPlants()

        default:
            exploreInformation.distributionsState = .loaded(
                .disabled(
                    showLocationCard()
                )
            )
        }
    }

}
