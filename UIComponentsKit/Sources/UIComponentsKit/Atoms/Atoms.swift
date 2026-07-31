//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 22/12/2025.
//

import SwiftUI
public enum Atoms {
    public enum Buttons {
        @MainActor public static func primary(_ model: BasicButtonModel, _ onTap: @escaping () -> Void) -> BasicButton {
            return BasicButton(model, onTap)
        }
        
        @MainActor public static func noBackground(_ model: NoBackgroundButtonModel) -> some View {
            return NoBackgroundButton(model)
        }
    }
    
    public enum Labels {
        @MainActor public static func primary(_ model: BasicLabelModel) -> some View {
            return BasicLabel(model)
        }
    }
    
    public enum Images {
        @MainActor public static func primary(_ model: BasicImageModel) -> some View {
            return BasicImage(model)
        }
        
        @MainActor public static func rounded(_ model: RoundedImageModel) -> some View {
            return RoundedImage(model)
        }
        
        @MainActor public static func circular(_ model: CircularImageModel) -> some View {
            return CircularImage(model)
        }
    }
    
    public enum Textfields {
        @MainActor public static func primary(_ model: BasicInputFieldModel) -> some View {
            return BasicInputField(model)
        }
        
        @MainActor public static func secure(_ model: BasicInputFieldModel) -> some View {
            return SecureInputField(model)
        }
        
        @MainActor public static func search(_ model: SearchInputFieldModel) -> some View {
            return SearchInputField(model)
        }
    }
    
    public enum Segments {
        @MainActor public static func primary(_ model: SegmentItemModel) -> some View {
            return SegmentItem(model)
        }
    }
    
    public enum Toasts {
        @MainActor public static func primary(_ model: BasicToastModel) -> some View {
            return BasicToast(model)
        }
    }
    
    public enum Shapes {
        @MainActor public static func dragPill() -> some View {
            return DragPill()
        }
    }
    
    public enum Views {
        @MainActor public static func loader() -> some View {
            return LoaderProgress()
        }
    }
}
