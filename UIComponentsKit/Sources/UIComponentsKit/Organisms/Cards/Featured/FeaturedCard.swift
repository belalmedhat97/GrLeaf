import SwiftUI

struct FeaturedCard: View {
    private let model: FeaturedCardModel
    private let cornerRadius: CGFloat = 24

    init(_ model: FeaturedCardModel) {
        self.model = model
    }

    var body: some View {
        VStack(spacing: .zero) {
            FeaturedCardImageSection(
                imageURL: model.iconUrl,
                title: model.title,
                scientificName: model.scientificName
            )
            FeaturedCardMetadataSection(
                family: model.family,
                genus: model.genus,
                year: model.year,
                rank: model.rank
            )
        }
        .frame(width: 280, height: 340)
        .background(.white)
        .clipShape(
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
        )
        .shadow(
            color: .black.opacity(0.12),
            radius: 12,
            x: 0,
            y: 6
        )
        .padding(.bottom, 8)
    }
}

private struct FeaturedCardImageSection: View {
    let imageURL: URL?
    let title: String
    let scientificName: String?

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            RemoteCachedImage(
                url: imageURL,
                content: { image in
                    image
                        .resizable()
                        .scaledToFill()
                },
                placeholder: {
                    Color.gray.opacity(0.16)
                        .overlay {
                            Image(systemName: "leaf")
                                .font(.system(size: 36, weight: .medium))
                                .foregroundStyle(.secondary)
                        }
                }
            )
            .frame(width: 280, height: 250)
            .clipped()

            LinearGradient(
                colors: [.clear, .black.opacity(0.72)],
                startPoint: .center,
                endPoint: .bottom
            )
            .allowsHitTesting(false)

            FeaturedCardTitle(
                title: title,
                scientificName: scientificName
            )
            .padding(12)
        }
        .frame(width: 280, height: 250)
        .clipShape(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
        )
    }
}

private struct FeaturedCardTitle: View {
    let title: String
    let scientificName: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.headline.weight(.bold))
                .foregroundStyle(.white)
                .lineLimit(2)

            if let scientificName, !scientificName.isEmpty {
                Text(scientificName)
                    .font(.subheadline)
                    .italic()
                    .foregroundStyle(.white.opacity(0.9))
                    .lineLimit(1)
            }
        }
    }
}

private struct FeaturedCardMetadataSection: View {
    let family: String?
    let genus: String?
    let year: Int?
    let rank: String?

    var body: some View {
        HStack(spacing: .zero) {
            FeaturedCardMetadataItem(
                icon: "leaf",
                title: "Family",
                value: family ?? "-"
            )
            FeaturedCardMetadataDivider()
            FeaturedCardMetadataItem(
                icon: "tree",
                title: "Genus",
                value: genus ?? "-"
            )
            FeaturedCardMetadataDivider()
            FeaturedCardMetadataItem(
                icon: "calendar",
                title: "Year",
                value: year.map(String.init) ?? "-"
            )
            FeaturedCardMetadataDivider()
            FeaturedCardMetadataItem(
                icon: "tag",
                title: "Rank",
                value: rank ?? "-"
            )
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.white)
    }
}

private struct FeaturedCardMetadataItem: View {
    let icon: String
    let title: String
    let value: String

    var body: some View {
        VStack(spacing: 5) {
            Image(systemName: icon)
                .font(.system(size: 18, weight: .medium))
                .foregroundStyle(Tokens.Colors.Backgrounds.darkGreen)

            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)

            Text(value)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.primary)
                .lineLimit(1)
                .minimumScaleFactor(0.65)
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 4)
    }
}

private struct FeaturedCardMetadataDivider: View {
    var body: some View {
        Rectangle()
            .fill(Color.secondary.opacity(0.22))
            .frame(width: 1, height: 56)
    }
}

#Preview {
    FeaturedCard(
        .init(
            id: 1,
            iconUrl: URL(
                string: "https://images.unsplash.com/photo-1441974231531-c6227db76b6e"
            ),
            title: "Evergreen oak",
            scientificName: "Quercus rotundifolia",
            family: "Fagaceae",
            genus: "Quercus",
            year: 1785,
            rank: "Species"
        )
    )
    .padding()
}
