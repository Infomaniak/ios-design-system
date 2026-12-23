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

import SwiftUI

/// Infomaniak Sans fonts named after the system text styles, with their default size and weight on the current platform.
///
/// Each font scales with Dynamic Type like the system text style of the same name.
/// Set ``body`` at the root of the app so that every text without an explicit font uses Infomaniak Sans:
///
/// ```swift
/// WindowGroup {
///     ContentView()
///         .font(ESDSFont.body)
/// }
/// ```
public enum ESDSFont {
    #if os(macOS)
    public static let largeTitle: Font = .custom(familyName, size: 26, relativeTo: .largeTitle)
    public static let title: Font = .custom(familyName, size: 22, relativeTo: .title)
    public static let title2: Font = .custom(familyName, size: 17, relativeTo: .title2)
    public static let title3: Font = .custom(familyName, size: 15, relativeTo: .title3)
    public static let headline: Font = .custom(familyName, size: 13, relativeTo: .headline).weight(.bold)
    public static let subheadline: Font = .custom(familyName, size: 11, relativeTo: .subheadline)
    public static let body: Font = .custom(familyName, size: 13, relativeTo: .body)
    public static let callout: Font = .custom(familyName, size: 12, relativeTo: .callout)
    public static let footnote: Font = .custom(familyName, size: 10, relativeTo: .footnote)
    public static let caption: Font = .custom(familyName, size: 10, relativeTo: .caption)
    public static let caption2: Font = .custom(familyName, size: 10, relativeTo: .caption2)
    #else
    public static let largeTitle: Font = .custom(familyName, size: 34, relativeTo: .largeTitle)
    public static let title: Font = .custom(familyName, size: 28, relativeTo: .title)
    public static let title2: Font = .custom(familyName, size: 22, relativeTo: .title2)
    public static let title3: Font = .custom(familyName, size: 20, relativeTo: .title3)
    public static let headline: Font = .custom(familyName, size: 17, relativeTo: .headline).weight(.semibold)
    public static let subheadline: Font = .custom(familyName, size: 15, relativeTo: .subheadline)
    public static let body: Font = .custom(familyName, size: 17, relativeTo: .body)
    public static let callout: Font = .custom(familyName, size: 16, relativeTo: .callout)
    public static let footnote: Font = .custom(familyName, size: 13, relativeTo: .footnote)
    public static let caption: Font = .custom(familyName, size: 12, relativeTo: .caption)
    public static let caption2: Font = .custom(familyName, size: 11, relativeTo: .caption2)
    #endif

    /// Reading the family name registers the font, so that every font above resolves to Infomaniak Sans.
    private static let familyName: String = {
        FontRegistration.register()
        return "Infomaniak Sans"
    }()
}

#Preview {
    ScrollView {
        VStack(alignment: .leading, spacing: 8) {
            Text(verbatim: "Large Title").font(ESDSFont.largeTitle)
            Text(verbatim: "Title").font(ESDSFont.title)
            Text(verbatim: "Title 2").font(ESDSFont.title2)
            Text(verbatim: "Title 3").font(ESDSFont.title3)
            Text(verbatim: "Headline").font(ESDSFont.headline)
            Text(verbatim: "Body")
            Text(verbatim: "Body bold").bold()
            Text(verbatim: "Body italic").italic()
            Text(verbatim: "Callout").font(ESDSFont.callout)
            Text(verbatim: "Subheadline").font(ESDSFont.subheadline)
            Text(verbatim: "Footnote").font(ESDSFont.footnote)
            Text(verbatim: "Caption").font(ESDSFont.caption)
            Text(verbatim: "Caption 2").font(ESDSFont.caption2)
        }
        .padding()
    }
    .font(ESDSFont.body)
}
