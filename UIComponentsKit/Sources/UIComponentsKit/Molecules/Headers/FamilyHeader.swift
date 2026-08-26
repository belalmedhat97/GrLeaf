//
//  FamilyHeader.swift
//  UIComponentsKit
//
//  Created by belal medhat on 18/08/2026.
//

import SwiftUI
struct FamilyHeader: View {
    
    private let model: FamilyHeaderModel
    
    init(_ model: FamilyHeaderModel) {
        self.model = model
    }
    
    var body: some View {
        ZStack(alignment: .center) {
            VStack(alignment: .leading, spacing: 0) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(model.name)
                        .font(
                            .system(
                                size: 36,
                                weight: .bold,
                                design: .rounded
                            )
                        )
                        .foregroundStyle(.primary)
                        .lineLimit(2)

                    Text(model.subtitle)
                        .font(.subheadline)
                        .italic()
                        .foregroundStyle(.secondary)

                    if let division = model.division {
                        HStack(spacing: 6) {
                            Image(systemName: "leaf.fill")
                                .font(.caption2)

                            Atoms.Labels.primary(
                                .init(
                                    text: division,
                                    style: .secondary,
                                    isMultiline: true
                                )
                            )
                        }
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(
                            Tokens.Colors.Backgrounds.lightGreen,
                            in: Capsule()
                        )
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(.horizontal, 20)
            .padding(.horizontal, 20)
        }
        .frame(maxWidth: .infinity)
        .overlay(alignment: .topTrailing) {
            Circle()
                .fill(Tokens.Colors.Backgrounds.lightGreen)
                .frame(width: 180, height: 180)
                .offset(x: 90, y: -90)
                .ignoresSafeArea(edges: .top)
        }
    }
}
public struct FamilyHeaderModel {
    let name: String
    let subtitle: String
    let division: String?
    public init(name: String,
                subtitle: String,
                division: String?) {
        self.name = name
        self.subtitle = subtitle
        self.division = division
    }
}

#Preview() {
    let headerModel = FamilyHeaderModel(
        name: "family.name",
        subtitle:  "Plant family",
        division: "family.division"
    )
    FamilyHeader(headerModel)
}
