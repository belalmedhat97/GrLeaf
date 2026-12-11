//
//  Molecules.swift
//  UIComponentsKit
//
//  Created by belal medhat on 07/01/2026.
//

import SwiftUI
@MainActor
public enum Molecules {
    public enum FormInput {
        @MainActor public static func primary(_ model: FormInputFieldModel) -> some View {
            return FormInputField(model)
        }
    }
    
    public enum Headers {
        @MainActor public static func basic(_ model: BasicHeaderModel) -> some View {
            return BasicHeader(model)
        }
        
        @MainActor public static func hero(_ model: HeroHeaderModel) -> some View {
            return HeroHeader(model)
        }
        
        @MainActor public static func seeAll(_ model: SeeAllHeaderModel) -> some View {
            return SeeAllHeader(model)
        }
    }
    
    public enum SegmentControls {
        @MainActor public static func primary<SegmentType: SegmentItemProtocol>(_ model: SegmentControlModel<SegmentType>) -> some View {
            return SegmentControl(model)
        }

        @MainActor public static func cardLayout(
            _ selection: Binding<PlantCardLayout>
        ) -> some View {
            return CardLayoutSegmentControl(selection: selection)
        }
    }
    
    public enum Lists {
        @MainActor public static func info(_ model: InfoListModel) -> some View {
            return InfoList(model)
        }
        
        @MainActor public static func taxonomy(_ model: [TaxonomyNodeModel]) -> some View {
            return TaxonomyChain(model)
        }
        
        @MainActor public static func chips(_ model: [chipModel]) -> some View {
            return CustomChipFlow(chips: model)
        }
    }
    
    public enum Cards {
        @MainActor public static func plant(_ model: PlantCardModel) -> some View {
            return PlantCard(model)
        }

        @MainActor public static func plantRow(_ model: PlantCardModel) -> some View {
            return PlantRowCard(model)
        }
        
        @MainActor public static func family(_ model: FamilyCardModel) -> some View {
            return FamilyCard(model)
        }

        @MainActor public static func genus(_ model: GenusCardModel) -> some View {
            return GenusCard(model)
        }

        @MainActor public static func continent(
            _ continent: Continent,
            action: @escaping () -> Void
        ) -> some View {
            return ContinentChip(continent: continent, action: action)
        }
        
        @MainActor public static func quick(_ model: QuickInfoModel) -> some View {
            return QuickInfoCard(model)
        }
        
        @MainActor public static func about(_ model: AboutCardModel) -> some View {
            return AboutCard(model)
        }
        
    }
    
    public enum Titles {
        @MainActor public static func section(_ model: SectionTitleModel) -> some View {
            return SectionTitle(model)
        }
    }
    
    public enum item {
        @MainActor public static func map(_ model: [PlantMapModel]) -> some View {
            return DistributionsMap(model)
        }
    }

}
