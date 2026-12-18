import DSL

/// Text roles and section bands, as the theme names them: the page says
/// what an element is (its outline level, its role, its kind of section)
/// and the theme decides how it looks (`data-type`, `data-band`). A page
/// never sets a size or a tone for these itself.
public extension HTML {
    /// A heading's place in the outline.
    enum HeadingLevel:
        Int,
        Sendable,
        Hashable,
        CaseIterable
    {
        case h1 = 1
        case h2
        case h3
        case h4
        case h5
        case h6

        public var tag: HTMLTag {
            switch self {
            case .h1: return .h1
            case .h2: return .h2
            case .h3: return .h3
            case .h4: return .h4
            case .h5: return .h5
            case .h6: return .h6
            }
        }
    }

    /// A heading at `level` in the outline, set in `role`: the level is for
    /// the outline (one `h1`, no skipped levels), the role for the look. A
    /// footer's `heading(.h2, role: .minor)`, a chapter's
    /// `heading(.h2, role: .chapter)`.
    static func heading(
        _ level: HeadingLevel,
        role: Theme.Tokens.Role,
        _ attrs: HTMLAttribute = HTMLAttribute(),
        @HTMLBuilder _ children: () -> [any HTMLNode]
    ) -> any HTMLNode {
        el(level.tag, typed(attrs, role), children)
    }

    /// Text in a role that is not a heading: a statement, a lead, a
    /// caption. A paragraph unless `tag` says otherwise.
    static func text(
        role: Theme.Tokens.Role,
        tag: HTMLTag = .p,
        _ attrs: HTMLAttribute = HTMLAttribute(),
        @HTMLBuilder _ children: () -> [any HTMLNode]
    ) -> any HTMLNode {
        el(tag, typed(attrs, role), children)
    }

    /// A section in the page's rhythm: the theme gives it the band's tone,
    /// the section gap and the seam. A `<section>` unless `tag` says
    /// otherwise (a `header`, a `footer`).
    static func band(
        _ band: Theme.Tokens.Sections.Band,
        tag: HTMLTag = .section,
        _ attrs: HTMLAttribute = HTMLAttribute(),
        @HTMLBuilder _ children: () -> [any HTMLNode]
    ) -> any HTMLNode {
        var attrs = attrs
        attrs.set(bandAttribute, band.rawValue)
        return el(tag, attrs, children)
    }

    /// `data-type`: the attribute the theme styles a text role by.
    static let typeAttribute = "data-type"
    /// `data-band`: the attribute the theme gives a section its tone by.
    static let bandAttribute = "data-band"

    private static func typed(
        _ attrs: HTMLAttribute,
        _ role: Theme.Tokens.Role
    ) -> HTMLAttribute {
        var attrs = attrs
        attrs.set(typeAttribute, role.rawValue)
        return attrs
    }
}
