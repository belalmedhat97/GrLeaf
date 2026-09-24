//
//  FeaturedCard.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/05/2026.
//
import SwiftUI
struct FeaturedCard: View {
    private let model: FeaturedCardModel
    private let cardCornerRadius: CGFloat = 24

    init(_ model: FeaturedCardModel) {
        self.model = model
    }

    var body: some View {
        GeometryReader { innerSpace in
            VStack(spacing: 0) {
                
                // MARK: - Image Section (Fills exactly 60% of card height)
                RemoteCachedImage(
                    url: model.iconUrl,
                    content: { image in
                        image
                            .resizable()
                            .scaledToFill()
                    },
                    placeholder: {
                        Color.gray.opacity(0.2)
                            .overlay(
                                Image(systemName: "leaf")
                                    .font(.title2)
                                    .foregroundStyle(.secondary)
                            )
                    }
                )
                .frame(width: innerSpace.size.width, height: innerSpace.size.height * 0.55)
                .background(Color.gray.opacity(0.1))
                .clipped()
                
                // MARK: - Details Section (Claims remaining bottom 40%)
                VStack(alignment: .leading, spacing: 16) {
                    
                    // Title with truncation on tight cells
                    VStack(alignment: .leading, spacing: 8) {
                        BasicLabel(.init(text: model.title, style: .headline2, isMultiline: true, multilineTextAlignment: .leading))
//                            .lineLimit(1)
                        
                        // Subtitle (Scientific Name)
                        if let scientific = model.scientificName {
                            BasicLabel(.init(text: scientific, style: .secondary))
                                .font(.caption)
                                .italic()
                                .lineLimit(1)
                        }
                    }


//                    Spacer(minLength: 4)

                    // Metadata Grid (Organically spaced without compression)
                    VStack(spacing: 8) {
                        HStack(spacing: 8) {
                            MetaChip(title: "Family", icon: "leaf", text: model.family ?? "-")
                            MetaChip(title: "Genus", icon: "tree", text: model.genus ?? "-")
                        }
                        .frame(maxWidth: .infinity)
                        
                        HStack(spacing: 8) {
                            MetaChip(title: "Year", icon: "calendar", text: "\(model.year ?? 0)")
                            MetaChip(title: "Rank", icon: "tag", text: model.rank ?? "-")
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 16)
                // Assigns exact complementary height to description panel
                .frame(
                    width: innerSpace.size.width,
                    alignment: .topLeading
                )
                .background(Color.white)
            }
            .frame(width: innerSpace.size.width, height: innerSpace.size.height)
        }
        .frame(width: 300, height: 500)
        
        .background(Color.white)
        .clipShape(
            RoundedRectangle(cornerRadius: Tokens.Layout.radius(.thirtyTwo))
        )
        // MARK: - Premium Diffused Shadow
        .shadow(color: Color.black.opacity(0.2), radius: 6, x: 0, y: 4)
        .padding(.bottom, 6)
    }
}

#Preview {
        FeaturedCard(
            .init(
                id: 1,
                iconUrl: URL(
                    string: "https://gravatar.com/avatar/230a8a612ced284312914275ba00eb15?s=400&d=robohash&r=x"
                ),
                title: "Monstera Deliciosa",
                scientificName: "Monstera deliciosa Liebm.",
                family: "Araceae",
                genus: "Monstera",
                year: 1849,
                rank: "Species",
                synonyms: [
                    "Philodendron pertusum Kunth & C.D.Bouché",
                    "Monstera borsigiana Engl.",
                    "Tornelia fragrans Gut."
                ]
            )
        )
//        .frame(width: 200, height: 300)
        .padding()
}


struct MetaChip: View {
    let title: String  // e.g., "FAMILY"
    let icon: String   // e.g., "leaf"
    let text: String   // e.g., "Araceae"
    
    var body: some View {
        HStack(spacing: 10) {
            // MARK: - Icon
            Image(systemName: icon)
                .font(.title3) // Slightly larger to balance the double-line text layout
                .foregroundStyle(.secondary)
                .frame(width: 24) // Keeps icons aligned across all chips
            
            // MARK: - Text Content Stack
            VStack(alignment: .leading, spacing: 2) {
                // Category Title
                Text(title.uppercased())
                    .font(.system(size: 10, weight: .bold))
                    .foregroundStyle(.secondary.opacity(0.8))
                
                // Value Data text
                Text(text)
                    .font(.footnote.weight(.bold))
                    .foregroundStyle(.primary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85) // Gracefully shrinks slightly if the string is tight
            }
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(Color(.systemGroupedBackground).opacity(0.4)) // Clean subtle tint
        )
        // MARK: - Explicit Border Outlines
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(Color.black.opacity(0.15), lineWidth: 1.2)
        )
    }
}
