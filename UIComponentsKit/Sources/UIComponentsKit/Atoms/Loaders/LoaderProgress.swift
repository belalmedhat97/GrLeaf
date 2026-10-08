//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 15/04/2026.
//

import SwiftUI

struct LoaderProgress: View {
    var body: some View {
        ProgressView()
            .padding(50)
            .tint(.green)
            .foregroundStyle(.green)
            .background(Color.white)
            .cornerRadius(35)
            .controlSize(.large)
            .progressViewStyle(.circular)
            .shadow(radius: 5)
    }
}

#Preview {
    Skeleton(.horizontalSection(.plants))
}

struct LoaderModifier: ViewModifier {
    let isLoading: Bool
    
    func body(content: Content) -> some View {
        ZStack {
            content
                .blur(radius: isLoading ? 5 : 0)
                .disabled(isLoading)
            if isLoading {
                LoaderProgress()
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.3), value: isLoading)
        .allowsHitTesting(!isLoading)
        
    }
}

struct SkeltonModifier: ViewModifier {
    var isLoading: Bool
    func body(content: Content) -> some View {
        content
            .disabled(isLoading)
            .redacted(reason: isLoading ? .placeholder : [])
    }
}

enum SkeletonType {
    enum SectionType {
        case families
        case genuies
        case plants
        case continents
    }

    case horizontalSection(SectionType)
    case continentDetailsHeader
    case geographySelector
    case countriesSection
    case plantsCounter
}

struct Skeleton: View {
    
    let type: SkeletonType
    
    init(_ type: SkeletonType) {
        self.type = type
    }
    
    var body: some View {
        Group {
            switch type {
            case .horizontalSection(let sectionType):
                GenericHorizontalSection(.init(header: .init(title: "Families",
                                                             buttonTitle: "See All"),
                                               items: Array(1...20),
                                               spacing: Tokens.Layout.size(.sixteen)),
                                         cell: { _ in
                    switch sectionType {
                    case .plants:
                        FeaturedCard(.init(id: 1,
                                           iconUrl: nil,
                                           title: "title",
                                           scientificName: "scientificName",
                                           family: "family",
                                           genus: "genus",
                                           year: 1997,
                                           rank: "rank"))
                    case .families:
                        FamilyCard(.init(id: 1,
                                         name: "belal",
                                         commonName: nil,
                                         slug: "medhat",
                                         division: "animals"))
                    case .genuies:
                        GenusCard(.init(genusName: "genus",
                                        familyName: "family"))
                    case .continents:
                        ContinentChip(
                            continent: .africa,
                            action: {}
                        )
                    }
                })
            case .continentDetailsHeader:
                ContinentDetailsHeaderSkeleton()
            case .geographySelector:
                GeographySelectorSkeleton()
            case .countriesSection:
                VStack(alignment: .leading, spacing: Tokens.Layout.size(.twelve)) {
                    Text("Countries in Continent")
                        .font(.title2.bold())
                    GeographySelectorSkeleton()
                }
            case .plantsCounter:
                Capsule()
                    .fill(.secondary.opacity(0.2))
                    .frame(width: 104, height: 36)
            }
        }
        .disabled(true)
        .redacted(reason: .placeholder)
        .shimmering()
        .accessibilityHidden(true)
    }
}

private struct ContinentDetailsHeaderSkeleton: View {
    var body: some View {
        HStack(spacing: Tokens.Layout.size(.sixteen)) {
            VStack(alignment: .leading, spacing: Tokens.Layout.size(.eight)) {
                Text("EXPLORE")
                    .font(.caption.weight(.semibold))
                Text("Native Plants Finder")
                    .font(.largeTitle.bold())
                Text("Discover plants by geographic origin")
                    .font(.subheadline)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            RoundedRectangle(cornerRadius: Tokens.Layout.size(.sixteen))
                .fill(.secondary.opacity(0.2))
                .frame(width: 128, height: 128)
        }
    }
}

private struct GeographySelectorSkeleton: View {
    var body: some View {
        HStack(spacing: Tokens.Layout.size(.eight)) {
            ForEach(0..<4, id: \.self) { index in
                Capsule()
                    .fill(.secondary.opacity(0.2))
                    .frame(width: index.isMultiple(of: 2) ? 96 : 120, height: 40)
            }
        }
        .clipped()
    }
}
struct ShimmerModifier: ViewModifier {

    func body(content: Content) -> some View {
        content
            .overlay {
                GeometryReader { geometry in
                    LinearGradient(
                        colors: [
                            .clear,
                            .white.opacity(0.25),
                            .clear
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                    .frame(width: geometry.size.width * 0.5)
                    .phaseAnimator([0.0, 1.0]) { shimmer, phase in
                        shimmer
                            .offset(
                                x: -geometry.size.width +
                                   (geometry.size.width * 2 * phase)
                            )
                    } animation: { _ in
                        .linear(duration: 1.4)
                    }
                }
                .mask(content)
            }
    }
}
extension View {
    func shimmering() -> some View {
        modifier(ShimmerModifier())
    }
}
