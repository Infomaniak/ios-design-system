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

import CoreText
@testable import ESDSTypography
import Testing
#if canImport(UIKit)
import UIKit
#elseif os(macOS)
import AppKit
#endif

struct ESDSTypographyTests {
    @Test(arguments: ["InfomaniakSans", "InfomaniakSansItalic"])
    func registersBundledFonts(postScriptName: String) {
        FontRegistration.register()
        FontRegistration.register()

        let font = CTFontCreateWithName(postScriptName as CFString, 17, nil)

        #expect(CTFontCopyPostScriptName(font) as String == postScriptName)
        #expect(CTFontCopyFamilyName(font) as String == "Infomaniak Sans")
    }

    #if canImport(UIKit)
    @Test(arguments: [
        (ESDSUIFont.largeTitle, UIFont.TextStyle.largeTitle),
        (ESDSUIFont.title, .title1),
        (ESDSUIFont.title2, .title2),
        (ESDSUIFont.title3, .title3),
        (ESDSUIFont.headline, .headline),
        (ESDSUIFont.subheadline, .subheadline),
        (ESDSUIFont.body, .body),
        (ESDSUIFont.callout, .callout),
        (ESDSUIFont.footnote, .footnote),
        (ESDSUIFont.caption, .caption1),
        (ESDSUIFont.caption2, .caption2),
    ])
    func matchesSystemTextStyleSize(font: UIFont, textStyle: UIFont.TextStyle) {
        #expect(font.familyName == "Infomaniak Sans")
        #expect(font.pointSize == UIFont.preferredFont(forTextStyle: textStyle).pointSize)
    }

    @Test(arguments: [
        (UIFont.Weight.regular, UILegibilityWeight.regular, 400.0),
        (.semibold, .regular, 600),
        (.regular, .bold, 600),
        (.semibold, .bold, 800),
    ])
    func appliesBoldText(weight: UIFont.Weight, legibilityWeight: UILegibilityWeight, expectedWeight: Double) {
        let traits = UITraitCollection(legibilityWeight: legibilityWeight)

        let font = ESDSUIFont.font(size: 17, weight: weight, relativeTo: .body, compatibleWith: traits)

        // CoreText omits axes left at their default value, which is 400 for `wght`.
        let variation = CTFontCopyVariation(font as CTFont) as? [Int: Double]
        #expect(variation?[0x7767_6874] ?? 400 == expectedWeight)
    }

    @Test func scalesWithDynamicType() {
        let traits = UITraitCollection(preferredContentSizeCategory: .accessibilityExtraExtraExtraLarge)

        #expect(ESDSUIFont.font(size: 17, relativeTo: .body, compatibleWith: traits).pointSize > 17)
    }
    #endif

    #if os(macOS)
    @Test func usesInfomaniakSansInAppKit() {
        let font = ESDSNSFont.headline

        let variation = CTFontCopyVariation(font as CTFont) as? [Int: Double]
        #expect(font.familyName == "Infomaniak Sans")
        #expect(font.pointSize == NSFont.preferredFont(forTextStyle: .headline).pointSize)
        #expect(variation?[0x7767_6874] == 700)
    }
    #endif
}
