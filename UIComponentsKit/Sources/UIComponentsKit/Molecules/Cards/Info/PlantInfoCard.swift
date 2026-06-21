//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 15/06/2026.
//

import SwiftUI
struct PlantInfoCard: View {
    private let model: PlantInfoCardModel
    init(_ model: PlantInfoCardModel) {
        self.model = model
    }
    var body: some View {
        VStack(spacing: .zero) {
            ZStack(alignment: .bottomLeading) {
                RemoteImage(.init(url: model.imageUrl, placeholder: Image(systemName: "leaf")))
                                    .aspectRatio(contentMode: .fill)
                                    .frame(height: 240)
                
                LinearGradient(
                    gradient: Gradient(colors: [.black.opacity(0.6), .black.opacity(0.2), .clear]),
                    startPoint: .bottom,
                    endPoint: .top
                )
                .frame(height: 100)
                
                VStack {
                    HStack {
                        Spacer()
                        CircularButton(.init(action: {
                            model.addToFavAction()
                        },
                                             image: Image(systemName: "heart")))
                    }
                    .padding([.horizontal, .top], Tokens.Layout.size(.sixteen))
                    Spacer()
                }
                
                InfoLabel(.init(title: model.commonName, subtitle: model.scientificName, titleStyle: .headline3, subtitleStyle: .subtitle))
                    .padding(.horizontal, Tokens.Layout.size(.twenty))
                    .padding(.bottom, Tokens.Layout.size(.twelve))
            }
            .frame(height: 240)
            
            VStack(spacing: Tokens.Layout.size(.twentyFour)) {
                LazyVGrid(columns: [GridItem(.flexible()),
                                    GridItem(.flexible())],
                          alignment: .leading,
                          spacing: Tokens.Layout.size(.twenty)) {
                    ForEach(model.informaticList, id: \.self) { info in
                        InformaticHeader(.init(label: info.label, value: info.value))
                    }
                }
            }
            .padding(Tokens.Layout.size(.twentyFour))
            .background(Color.white)
        }
        .background(Color.white)
        .cornerRadius(Tokens.Layout.radius(.thirtyTwo))
        .shadow(color: Color.black.opacity(0.08), radius: 15, x: 0, y: 5)
        .padding()
    }
}

struct PlantCard_Previews: PreviewProvider {
    static var previews: some View {
        ZStack {
            Color(.systemGray6).edgesIgnoringSafeArea(.all)
            ScrollView {
                PlantInfoCard(.init(id: 100,
                                    imageUrl: URL(string: "https://gravatar.com/avatar/230a8a612ced284312914275ba00eb15?s=400&d=robohash&r=x")!,
                                    commonName: "Monstera Deliciosa",
                                    scientificName: "Monstera deliciosa",
                                    informaticList: [
                                        InformaticHeaderModel(label: "Family", value: "Araceae"),
                                                            InformaticHeaderModel(label: "Genus", value: "Monstera"),
                                                            InformaticHeaderModel(label: "Division", value: "Magnoliophyta"),
                                                            InformaticHeaderModel(label: "Origin", value: "Central America")
                                    ],
                                    addToFavAction: {})
                    )
            }
        }
    }
}
