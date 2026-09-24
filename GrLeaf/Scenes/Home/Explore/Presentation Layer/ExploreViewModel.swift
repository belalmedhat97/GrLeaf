//
//  ExploreViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 07/09/2026.
//

import Foundation
import UIComponentsKit
import SwiftUI
import MapKit
@MainActor
@Observable
final class ExploreViewModel {
    var exploreInformation: ExplorePageModel
    private let dependencies: ExploreDependecies
    private var locationPermissionTask: Task<Void, Never>?
    var alert: UIAppAlert?
    init(_ dependencies: ExploreDependecies) {
        self.dependencies = dependencies
        exploreInformation = .init(familyState: .loading,
                                   genusState: .loading,
                                   distributionsState: .loading)
    }
    
    private func loadGenera() async {
        do {
            let weekOfYear = Calendar.current.component(.weekOfYear, from: Date())
            let response = try await self.dependencies.genusUseCase.getGenuses(query: .init(page: weekOfYear))
            let cards = self.dependencies.uiMapper.mapGenus(response.data)
            let header = self.dependencies.uiMapper.mapSectionHeader(.genus(response.total))
            exploreInformation.genusState = .loaded(.init(header: header,
                                                          items: cards))
        } catch let error {
            exploreInformation.genusState = .failed(dependencies.uiMapper.mapError(error.localizedDescription))
        }
        
    }
    
    private func loadFamilies() async {
        do {
            let specificPage = Int.random(in: 1...35)
            let response = try await dependencies.seeAllUseCase.getFamilies(query: .init(page: specificPage))
            let cards = self.dependencies.uiMapper.mapFamilies(response.data)
            let header = self.dependencies.uiMapper.mapSectionHeader(.families(response.total))
            exploreInformation.familyState = .loaded(.init(header: header,
                                                           items: cards))
        } catch let error {
            exploreInformation.familyState = .failed(dependencies.uiMapper.mapError(error.localizedDescription))
        }
        
        
    }
    
    private func loadPlants() async {
        
        guard dependencies.locationManager.isAuthorized else {
            exploreInformation.distributionsState = .loaded(.disabled(makeLocationCard()))
            return
        }
        do {
            let weekOfYear = Calendar.current.component(.weekOfYear, from: Date())
            let response = try await dependencies.seeAllUseCase.getPlants(query: .init(page: weekOfYear))
            let cards = self.dependencies.uiMapper.mapPlants(response.plants)
            let header = self.dependencies.uiMapper.mapSectionHeader(.plants(response.total))
            exploreInformation.distributionsState = .loaded(.enabled(.init(header: header,
                                                                           items: cards)))
        } catch let error {
            exploreInformation.familyState = .failed(dependencies.uiMapper.mapError(error.localizedDescription))
        }
        
    }
    
    func loadScreen() async {
        guard !Task.isCancelled else { return }
        await withTaskGroup(of: Void.self) { group in
            group.addTask { await self.loadFamilies() }
            group.addTask { await self.loadPlants() }
            group.addTask { await self.loadGenera() }
        }
    }
    
    private func makeLocationCard() -> LocationCardModel {
        dependencies.uiMapper.mapLocationCard { [weak self] in
            self?.requestLocation()
        }
    }
    
    private func requestLocation() {
        Task { [weak self] in
             await self?.requestUserLocation()
         }
    }
    
    func requestUserLocation() async {
        do {
            let countryCode = try await dependencies.locationManager.requestCountry()
            print(countryCode)
        } catch is CancellationError {
            return
        } catch LocationError.permissionDenied, LocationError.permissionRestricted {
            alert = self.dependencies.uiMapper.mapAlert { [weak self] in
                self?.openSettings()
            }
        } catch let error {
            print(error)
        }
    }
    
    private func openSettings() {
        guard let url = URL(string: UIApplication.openSettingsURLString) else {
            return
        }
        
        UIApplication.shared.open(url)
    }
}
