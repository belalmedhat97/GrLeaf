import SwiftUI

struct FavoritesPage: View {
    private let model: FavoritesPageModel
    private let onSelectPlant: (FeaturedCardModel) -> Void
    private let onLoadMore: (FeaturedCardModel) -> Void

    init(
        _ model: FavoritesPageModel,
        onSelectPlant: @escaping (FeaturedCardModel) -> Void,
        onLoadMore: @escaping (FeaturedCardModel) -> Void
    ) {
        self.model = model
        self.onSelectPlant = onSelectPlant
        self.onLoadMore = onLoadMore
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Tokens.Layout.size(.sixteen)) {
            FavoritesHeaderSection(
                title: model.title,
                searchField: model.searchField
            )
            Divider()
                .padding(.horizontal, -Tokens.Layout.padding(.sixteen))
            FavoritesContentSection(
                state: model.contentState,
                onSelectPlant: onSelectPlant,
                onLoadMore: onLoadMore
            )
        }
        .padding(.horizontal, Tokens.Layout.padding(.sixteen))
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                PlantsCounterTemplate(model.plantsCounterState)
            }
        }
    }
}

private struct FavoritesHeaderSection: View {
    let title: BasicLabelModel
    let searchField: SearchInputFieldModel

    var body: some View {
        VStack(alignment: .leading, spacing: Tokens.Layout.size(.sixteen)) {
            BasicLabel(title)
            SearchBar(searchField)
        }
    }
}

private struct FavoritesContentSection: View {
    let state: ViewState<FavoritesCollectionModel>
    let onSelectPlant: (FeaturedCardModel) -> Void
    let onLoadMore: (FeaturedCardModel) -> Void

    var body: some View {
        Group {
            switch state {
            case .idle:
                Spacer()
            case .loading:
                LoaderProgress()
            case .loaded(let collection):
                VerticalGrid(
                    items: collection.plants,
                    columns: collection.columns,
                    spacing: collection.spacing
                ) { plant in
                    Molecules.Cards.featured(plant)
                        .contentShape(Rectangle())
                        .onTapGesture {
                            onSelectPlant(plant)
                        }
                        .onAppear {
                            onLoadMore(plant)
                        }
                }
            case .empty(let model), .failed(let model):
                ViewStateCard(model)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    FavoritesPage(
        .init(
            title: .init(text: "Favorites", style: .headline2),
            searchField: .init(
                placeholder: "Search saved plants",
                text: "",
                style: .primary
            ),
            plantsCounterState: .loaded(
                .init(
                    count: 0,
                    isLoading: false,
                    accessibilityLabel: "0 plants"
                )
            ),
            contentState: .empty(
                .init(
                    title: "No Favorite Plants",
                    body: "Favorite plants will appear here.",
                    icon: .server
                )
            )
        ),
        onSelectPlant: { _ in },
        onLoadMore: { _ in }
    )
}
