//
//  Molecules.swift
//  UIComponentsKit
//
//  Created by belal medhat on 07/01/2026.
//

import SwiftUI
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
    }
    
    public enum SegmentControls {
        @MainActor public static func primary<SegmentType: SegmentItemProtocol>(_ model: SegmentControlModel<SegmentType>) -> some View {
            return SegmentControl(model)
        }
    }
    
    public enum Lists {
        @MainActor public static func info(_ model: InfoListModel) -> some View {
            return InfoList(model)
        }
    }
    
    public enum Cards {
        @MainActor public static func featured(_ model: FeaturedCardModel) -> some View {
            return FeaturedCard(model)
        }
        
        @MainActor public static func family(_ model: FamilyCardModel) -> some View {
            return FamilyCard(model)
        }
    }

}
