/// An element name. Known HTML and SVG elements are cases, so a misspelled
/// tag is a compile error and a lowering can switch over them; anything
/// else (custom elements, rare SVG) is `.custom`, which compares by name.
public enum HTMLTag:
    Sendable,
    Hashable,
    CustomStringConvertible
{
    // HTML
    case a
    case abbr
    case address
    case area
    case article
    case aside
    case audio
    case b
    case base
    case bdi
    case bdo
    case blockquote
    case body
    case br
    case button
    case canvas
    case caption
    case cite
    case code
    case col
    case colgroup
    case data
    case datalist
    case dd
    case del
    case details
    case dfn
    case dialog
    case div
    case dl
    case dt
    case em
    case embed
    case fieldset
    case figcaption
    case figure
    case footer
    case form
    case h1
    case h2
    case h3
    case h4
    case h5
    case h6
    case head
    case header
    case hgroup
    case hr
    case html
    case i
    case iframe
    case img
    case input
    case ins
    case kbd
    case label
    case legend
    case li
    case link
    case main
    case map
    case mark
    case menu
    case meta
    case meter
    case nav
    case noscript
    case object
    case ol
    case optgroup
    case option
    case output
    case p
    case param
    case picture
    case pre
    case progress
    case q
    case rp
    case rt
    case ruby
    case s
    case samp
    case script
    case search
    case section
    case select
    case slot
    case small
    case source
    case span
    case strong
    case style
    case sub
    case summary
    case sup
    case table
    case tbody
    case td
    case template
    case textarea
    case tfoot
    case th
    case thead
    case time
    case title
    case tr
    case track
    case u
    case ul
    case `var`
    case video
    case wbr

    // SVG
    case svg
    case g
    case path
    case desc
    case filter
    case marker
    case circle
    case ellipse
    case line
    case polyline
    case polygon
    case rect
    case defs
    case use
    case symbol
    case linearGradient
    case radialGradient
    case stop
    case clipPath
    case mask
    case text
    case tspan

    /// An element outside the vocabulary above.
    case custom(String)

    /// The element for a name, as a case when the name is in the vocabulary.
    public init(
        name: String
    ) {
        self = Self.byName[name] ?? Self.byName[name.lowercased()] ?? .custom(name)
    }

    /// `h1` … `h6`, clamping `level` into that range.
    public static func heading(
        _ level: Int
    ) -> Self {
        switch min(max(level, 1), 6) {
        case 1: return .h1
        case 2: return .h2
        case 3: return .h3
        case 4: return .h4
        case 5: return .h5
        default: return .h6
        }
    }

    public var name: String {
        switch self {
        case .a: return "a"
        case .abbr: return "abbr"
        case .address: return "address"
        case .area: return "area"
        case .article: return "article"
        case .aside: return "aside"
        case .audio: return "audio"
        case .b: return "b"
        case .base: return "base"
        case .bdi: return "bdi"
        case .bdo: return "bdo"
        case .blockquote: return "blockquote"
        case .body: return "body"
        case .br: return "br"
        case .button: return "button"
        case .canvas: return "canvas"
        case .caption: return "caption"
        case .cite: return "cite"
        case .code: return "code"
        case .col: return "col"
        case .colgroup: return "colgroup"
        case .data: return "data"
        case .datalist: return "datalist"
        case .dd: return "dd"
        case .del: return "del"
        case .details: return "details"
        case .dfn: return "dfn"
        case .dialog: return "dialog"
        case .div: return "div"
        case .dl: return "dl"
        case .dt: return "dt"
        case .em: return "em"
        case .embed: return "embed"
        case .fieldset: return "fieldset"
        case .figcaption: return "figcaption"
        case .figure: return "figure"
        case .footer: return "footer"
        case .form: return "form"
        case .h1: return "h1"
        case .h2: return "h2"
        case .h3: return "h3"
        case .h4: return "h4"
        case .h5: return "h5"
        case .h6: return "h6"
        case .head: return "head"
        case .header: return "header"
        case .hgroup: return "hgroup"
        case .hr: return "hr"
        case .html: return "html"
        case .i: return "i"
        case .iframe: return "iframe"
        case .img: return "img"
        case .input: return "input"
        case .ins: return "ins"
        case .kbd: return "kbd"
        case .label: return "label"
        case .legend: return "legend"
        case .li: return "li"
        case .link: return "link"
        case .main: return "main"
        case .map: return "map"
        case .mark: return "mark"
        case .menu: return "menu"
        case .meta: return "meta"
        case .meter: return "meter"
        case .nav: return "nav"
        case .noscript: return "noscript"
        case .object: return "object"
        case .ol: return "ol"
        case .optgroup: return "optgroup"
        case .option: return "option"
        case .output: return "output"
        case .p: return "p"
        case .param: return "param"
        case .picture: return "picture"
        case .pre: return "pre"
        case .progress: return "progress"
        case .q: return "q"
        case .rp: return "rp"
        case .rt: return "rt"
        case .ruby: return "ruby"
        case .s: return "s"
        case .samp: return "samp"
        case .script: return "script"
        case .search: return "search"
        case .section: return "section"
        case .select: return "select"
        case .slot: return "slot"
        case .small: return "small"
        case .source: return "source"
        case .span: return "span"
        case .strong: return "strong"
        case .style: return "style"
        case .sub: return "sub"
        case .summary: return "summary"
        case .sup: return "sup"
        case .table: return "table"
        case .tbody: return "tbody"
        case .td: return "td"
        case .template: return "template"
        case .textarea: return "textarea"
        case .tfoot: return "tfoot"
        case .th: return "th"
        case .thead: return "thead"
        case .time: return "time"
        case .title: return "title"
        case .tr: return "tr"
        case .track: return "track"
        case .u: return "u"
        case .ul: return "ul"
        case .`var`: return "var"
        case .video: return "video"
        case .wbr: return "wbr"
        case .svg: return "svg"
        case .g: return "g"
        case .path: return "path"
        case .desc: return "desc"
        case .filter: return "filter"
        case .marker: return "marker"
        case .circle: return "circle"
        case .ellipse: return "ellipse"
        case .line: return "line"
        case .polyline: return "polyline"
        case .polygon: return "polygon"
        case .rect: return "rect"
        case .defs: return "defs"
        case .use: return "use"
        case .symbol: return "symbol"
        case .linearGradient: return "linearGradient"
        case .radialGradient: return "radialGradient"
        case .stop: return "stop"
        case .clipPath: return "clipPath"
        case .mask: return "mask"
        case .text: return "text"
        case .tspan: return "tspan"
        case .custom(let name): return name
        }
    }

    public var description: String {
        name
    }

    /// Elements without content or a closing tag.
    public var isVoid: Bool {
        switch self {
        case .area, .base, .br, .col, .embed, .hr, .img, .input, .link, .meta, .param, .source, .track, .wbr:
            return true
        default:
            return false
        }
    }

    /// `.h1` … `.h6` as 1 … 6.
    public var headingLevel: Int? {
        switch self {
        case .h1: return 1
        case .h2: return 2
        case .h3: return 3
        case .h4: return 4
        case .h5: return 5
        case .h6: return 6
        default: return nil
        }
    }

    public static let known: [HTMLTag] = [
        .a,
        .abbr,
        .address,
        .area,
        .article,
        .aside,
        .audio,
        .b,
        .base,
        .bdi,
        .bdo,
        .blockquote,
        .body,
        .br,
        .button,
        .canvas,
        .caption,
        .cite,
        .code,
        .col,
        .colgroup,
        .data,
        .datalist,
        .dd,
        .del,
        .details,
        .dfn,
        .dialog,
        .div,
        .dl,
        .dt,
        .em,
        .embed,
        .fieldset,
        .figcaption,
        .figure,
        .footer,
        .form,
        .h1,
        .h2,
        .h3,
        .h4,
        .h5,
        .h6,
        .head,
        .header,
        .hgroup,
        .hr,
        .html,
        .i,
        .iframe,
        .img,
        .input,
        .ins,
        .kbd,
        .label,
        .legend,
        .li,
        .link,
        .main,
        .map,
        .mark,
        .menu,
        .meta,
        .meter,
        .nav,
        .noscript,
        .object,
        .ol,
        .optgroup,
        .option,
        .output,
        .p,
        .param,
        .picture,
        .pre,
        .progress,
        .q,
        .rp,
        .rt,
        .ruby,
        .s,
        .samp,
        .script,
        .search,
        .section,
        .select,
        .slot,
        .small,
        .source,
        .span,
        .strong,
        .style,
        .sub,
        .summary,
        .sup,
        .table,
        .tbody,
        .td,
        .template,
        .textarea,
        .tfoot,
        .th,
        .thead,
        .time,
        .title,
        .tr,
        .track,
        .u,
        .ul,
        .`var`,
        .video,
        .wbr,
        .svg,
        .g,
        .path,
        .desc,
        .filter,
        .marker,
        .circle,
        .ellipse,
        .line,
        .polyline,
        .polygon,
        .rect,
        .defs,
        .use,
        .symbol,
        .linearGradient,
        .radialGradient,
        .stop,
        .clipPath,
        .mask,
        .text,
        .tspan,
    ]

    private static let byName: [String: HTMLTag] = Dictionary(
        uniqueKeysWithValues: known.map { ($0.name, $0) }
    )

    public static func == (
        lhs: Self,
        rhs: Self
    ) -> Bool {
        lhs.name == rhs.name
    }

    public func hash(
        into hasher: inout Hasher
    ) {
        hasher.combine(name)
    }
}
