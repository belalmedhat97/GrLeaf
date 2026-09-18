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
    }
    case horizontalSection(SectionType)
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
                                         cell: { item in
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
                    }
                    
                })
            }
        }.disabled(true)
            .redacted(reason: .placeholder)
        
    }
}
