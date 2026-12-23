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

#if canImport(UIKit)
import UIKit

/// Infomaniak Sans fonts named after the system text styles, with their default size and weight, for UIKit.
///
/// Like `UIFont.preferredFont(forTextStyle:)`, each font is scaled for the current content size category
/// and heavier when Bold Text is enabled. Set `adjustsFontForContentSizeCategory` on labels so that they
/// follow later text size changes.
public enum ESDSUIFont {
    public static var largeTitle: UIFont { font(size: 34, relativeTo: .largeTitle) }
    public static var title: UIFont { font(size: 28, relativeTo: .title1) }
    public static var title2: UIFont { font(size: 22, relativeTo: .title2) }
    public static var title3: UIFont { font(size: 20, relativeTo: .title3) }
    public static var headline: UIFont { font(size: 17, weight: .semibold, relativeTo: .headline) }
    public static var subheadline: UIFont { font(size: 15, relativeTo: .subheadline) }
    public static var body: UIFont { font(size: 17, relativeTo: .body) }
    public static var callout: UIFont { font(size: 16, relativeTo: .callout) }
    public static var footnote: UIFont { font(size: 13, relativeTo: .footnote) }
    public static var caption: UIFont { font(size: 12, relativeTo: .caption1) }
    public static var caption2: UIFont { font(size: 11, relativeTo: .caption2) }

    static func font(
        size: CGFloat,
        weight: UIFont.Weight = .regular,
        relativeTo textStyle: UIFont.TextStyle,
        compatibleWith traitCollection: UITraitCollection? = nil
    ) -> UIFont {
        FontRegistration.register()
        let isBoldTextEnabled = (traitCollection ?? .current).legibilityWeight == .bold
        let wght = variableWeight(weight) + (isBoldTextEnabled ? 200 : 0)
        let descriptor = UIFontDescriptor(fontAttributes: [
            .name: "InfomaniakSans",
            UIFontDescriptor.AttributeName(rawValue: kCTFontVariationAttribute as String): [wghtAxisTag: min(wght, 900)]
        ])
        return UIFontMetrics(forTextStyle: textStyle)
            .scaledFont(for: UIFont(descriptor: descriptor, size: size), compatibleWith: traitCollection)
    }

    private static let wghtAxisTag = 0x7767_6874

    private static func variableWeight(_ weight: UIFont.Weight) -> CGFloat {
        switch weight {
        case .bold: 700
        case .semibold: 600
        case .medium: 500
        default: 400
        }
    }
}
#endif
