/*
 Infomaniak Design System - iOS App
 Copyright (C) 2026 Infomaniak Network SA

 This program is free software: you can redistribute it and/or modify
 it under the terms of the GNU General Public License as published by
 the Free Software Foundation, either version 3 of the License, or
 (at your option) any later version.

 This program is distributed in the hope that it will be useful,
 but WITHOUT ANY WARRANTY; without even the implied warranty of
 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 GNU General Public License for more details.

 You should have received a copy of the GNU General Public License
 along with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#if os(macOS)
import AppKit

/// Infomaniak Sans fonts named after the system text styles, with their default macOS size and weight, for AppKit.
public enum ESDSNSFont {
    public static var largeTitle: NSFont { font(size: 26) }
    public static var title: NSFont { font(size: 22) }
    public static var title2: NSFont { font(size: 17) }
    public static var title3: NSFont { font(size: 15) }
    public static var headline: NSFont { font(size: 13, weight: .bold) }
    public static var subheadline: NSFont { font(size: 11) }
    public static var body: NSFont { font(size: 13) }
    public static var callout: NSFont { font(size: 12) }
    public static var footnote: NSFont { font(size: 10) }
    public static var caption: NSFont { font(size: 10) }
    public static var caption2: NSFont { font(size: 10) }

    private static func font(size: CGFloat, weight: NSFont.Weight = .regular) -> NSFont {
        FontRegistration.register()
        let descriptor = NSFontDescriptor(fontAttributes: [
            .name: "InfomaniakSans",
            NSFontDescriptor.AttributeName(rawValue: kCTFontVariationAttribute as String): [wghtAxisTag: variableWeight(weight)]
        ])
        return NSFont(descriptor: descriptor, size: size) ?? .systemFont(ofSize: size, weight: weight)
    }

    private static let wghtAxisTag = 0x7767_6874

    private static func variableWeight(_ weight: NSFont.Weight) -> CGFloat {
        switch weight {
        case .bold: 700
        case .semibold: 600
        case .medium: 500
        default: 400
        }
    }
}
#endif
