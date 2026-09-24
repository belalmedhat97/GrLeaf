//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/12/2025.
//

import SwiftUI
extension Tokens {
    public enum Icons {
        public enum Leafs {
            public static let green = ImageResource.leafGreen
            public static let white = ImageResource.leafWhite
        }
        
        public enum Flowers {
            public static let pot = ImageResource.flowerPot
        }
        
        public enum Objects {
            public enum Rectangle {
                public static let green = ImageResource.rectangleGreen
            }
            public enum circles {
                public static let checkmark = ImageResource.checkmarkCircleFill
            }
            
            public enum Generics {
                public static let shield = ImageResource.shieldGreen
                public static let inbox = ImageResource.inboxGreen
                public static let sentEmail = ImageResource.sendMailGreen
                public static let error = ImageResource.xmarkOctagon
                public static let filter = ImageResource.filtersGreen

            }
        }
    }
    public enum Backgrounds {
        public enum Cards {
            public static let location = ImageResource.landscape
        }
    }
}

