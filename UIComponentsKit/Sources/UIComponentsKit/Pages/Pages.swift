//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 23/07/2026.
//

import SwiftUI
public enum Pages {
    public enum Screens {
        @MainActor public static func plant(
            _ state: ViewState<PlantDetailsPageModel>,
            showsActions: Bool,
            isSaved: Bool,
            isUpdating: Bool,
            shareText: String,
            onToggleFavorite: @escaping () -> Void,
            onAskAI: @escaping () -> Void
        ) -> some View {
            PlantDetailsPage(state: state, onAskAI: onAskAI)
                .toolbar {
                    if showsActions {
                        PlantDetailActions(
                            isSaved: isSaved,
                            isUpdating: isUpdating,
                            shareText: shareText,
                            onToggleFavorite: onToggleFavorite
                        )
                    }
                }
        }

        @MainActor public static func paginated<Value, Content: View>(
            state: ViewState<Value>,
            paginationFailed: Bool,
            retry: @escaping () -> Void,
            @ViewBuilder content: () -> Content
        ) -> some View {
            VStack {
                content()
                if case .failed = state {
                    Button("Try Again", action: retry)
                } else if paginationFailed {
                    Button("Retry Loading More", action: retry)
                }
            }
        }

        @MainActor public static func register(
            header: BasicHeaderModel,
            segments: SegmentControlModel<RegisterSegmentTypes>,
            signIn: SigninFormModel,
            signUp: SignupFormModel,
            onSignIn: @escaping () -> Void,
            onSignUp: @escaping () -> Void
        ) -> some View {
            RegisterPage(header: header, segments: segments, signIn: signIn, signUp: signUp,
                         onSignIn: onSignIn, onSignUp: onSignUp)
        }

        @MainActor public static func plant(_ model: PlantDetailsPageModel) -> some View {
            PlantDetailsPage(model)
        }
        
        @MainActor public static func seeAll<Item: Hashable, Content: View>(_ model: SeeAllPageModel<Item>,
                                                                            cell: @escaping (Item) -> Content) -> some View {
            SeeAllPage(model, cell: cell)
        }

        @MainActor public static func familyDetails(
            _ model: FamilyDetailsPageModel,
            onSelectPlant: @escaping (PlantCardModel) -> Void
        ) -> some View {
            FamilyDetailsPage(model, onSelectPlant: onSelectPlant)
                .padding(.horizontal, Tokens.Layout.padding(.sixteen))
        }

        @MainActor public static func favorites(
            _ model: FavoritesPageModel,
            onSelectPlant: @escaping (PlantCardModel) -> Void,
            onLoadMore: @escaping (PlantCardModel) -> Void
        ) -> some View {
            FavoritesPage(
                model,
                onSelectPlant: onSelectPlant,
                onLoadMore: onLoadMore
            )
        }

        @MainActor public static func continentDetails(
            _ model: ContinentDetailsPageModel,
            onSelectPlant: @escaping (PlantCardModel) -> Void = { _ in },
            onSeeAllPlants: @escaping () -> Void = {}
        ) -> some View {
            ContinentDetailsPage(
                model,
                onSelectPlant: onSelectPlant,
                onSeeAllPlants: onSeeAllPlants
            )
        }
        
        @MainActor public static func feeds(
            _ model: FeedsPageModel,
            onSelectPlant: @escaping (Int) -> Void = { _ in },
            onSelectFamily: @escaping (FamilyCardModel) -> Void = { _ in },
            onSeeAllPlants: @escaping () -> Void = {},
            onSeeAllFamilies: @escaping () -> Void = {}
        ) -> some View {
            FeedsPage(
                model,
                onSelectPlant: onSelectPlant,
                onSelectFamily: onSelectFamily,
                onSeeAllPlants: onSeeAllPlants,
                onSeeAllFamilies: onSeeAllFamilies
            )
        }

        @MainActor public static func explore(
            _ model: ExplorePageModel,
            onSelect: @escaping (ExploreSelection) -> Void = { _ in },
            onSeeAll: @escaping (ExploreSection) -> Void = { _ in }
        ) -> some View {
            ExplorePage(
                model,
                onSelect: onSelect,
                onSeeAll: onSeeAll
            )
        }

        @MainActor public static func profile(
            _ model: ProfilePageModel,
            onAction: @escaping (ProfilePageAction) -> Void,
            onRetry: @escaping () -> Void
        ) -> some View {
            ProfilePage(model, onAction: onAction, onRetry: onRetry)
        }

        @MainActor public static func profileEditor(
            kind: ProfileEditorKind,
            initialValue: String = "",
            isSaving: Bool = false,
            onSave: @escaping (String) -> Void
        ) -> some View {
            ProfileEditorPage(
                kind: kind,
                initialValue: initialValue,
                isSaving: isSaving,
                onSave: onSave
            )
        }
    }
    public enum Sheets {
        @MainActor public static func filter(_ model: FilterPageModel) -> some View {
            FilterPage(model)
        }
    }
    
}
