//
//  InfoList.swift
//  UIComponentsKit
//
//  Created by belal medhat on 16/03/2026.
//

import SwiftUI
struct InfoList: View {
    
    private let model: InfoListModel
    
    init(_ model: InfoListModel) {
        self.model = model
    }
    
    var body: some View {
        ScrollView() {
            LazyVStack(spacing: Tokens.Layout.size(.sixteen)) {
                ForEach(model.items) {item in
                    InfoLabel(item)
                        .padding(.leading, 8)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
        }
    }
}

#Preview {
    let infoIcon = RoundedImageModel.init(image: Tokens.Icons.Objects.Generics.shield,
                                                     imageSize: CGSize(width: Tokens.Layout.size(.sixteen),
                                                                       height: Tokens.Layout.size(.sixteen)),
                                                     cornerRadius: Tokens.Layout.radius(.eight),
                                                     backgroundSize: CGSize(width: Tokens.Layout.Components.avatarThumb,
                                                                            height: Tokens.Layout.Components.avatarThumb),
                                                     backgroundColor: Tokens.Colors.Backgrounds.lightGreen)
    let infoList = InfoListModel([
        InfoLabelModel(
            icon: infoIcon,
            title: "Location",
            subtitle: "Lisbon",
            titleStyle: .body,
            subtitleStyle: .caption
        ),
        InfoLabelModel(
            icon: infoIcon,
            title: "Time",
            subtitle: "10:30 AM",
            titleStyle: .body,
            subtitleStyle: .caption
        ),
        InfoLabelModel(
            icon: infoIcon,
            title: "Status",
            subtitle: "Open",
            titleStyle: .body,
            subtitleStyle: .caption
        )
    ])
    InfoList(infoList)
}
