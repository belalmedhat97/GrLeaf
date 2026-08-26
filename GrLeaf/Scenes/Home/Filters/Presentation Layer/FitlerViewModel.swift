//
//  FitlerViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 10/08/2026.
//

import SwiftUI
import UIComponentsKit

//@Observable
final class FilterViewModel {
    private let viewMapper: FilterUIMapper
    var filterPageInformation: FilterPageModel
    var router: any AppRouter

    init(
        screenType: SeeAllPageType,
        selectedFilters: [String: String],
        router: any AppRouter
    ) {
        self.router = router
        self.viewMapper = FilterUIMapper()
        filterPageInformation = viewMapper.getFilterData(for: screenType)
        filterPageInformation.applySelectedParameters(selectedFilters)
        filterPageInformation.footer.onReset = { [weak self] in
            guard let self = self else { return }
            self.resetFilters()
        }
        
        filterPageInformation.footer.onApply = { [weak self] in
            guard let self = self else { return }
            print(filterPageInformation.sections)
            applyFilters()
        }
    }

    func resetFilters() {
        for index in filterPageInformation.sections.indices {
            if let firstOption = filterPageInformation.sections[index].options.first {
                filterPageInformation.sections[index].selectedOptionID = firstOption.id
            }
        }
    }

    func applyFilters() {
        router.dismissSheet(.success(filterPageInformation.toQueryParameters()))
    }
}
