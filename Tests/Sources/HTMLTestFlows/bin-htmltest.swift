import HTML
import TestFlows

@main
enum HTMLTestFlowMain {
    static func main() async {
        await TestFlowCLI.run(
            suite:
                HTMLFlowSuite.self
        )
    }
}

enum HTMLFlowSuite:
    TestFlowRegistry
{
    static let title =
        "HTML semantic flows"

    static let flows:
        [TestFlow] =
    [
        serializationPolicy,
        semanticContentParity,
        plainTextCollection,
        timeElement,
        tagVocabulary,
        classMerge,
        themeRoles,
    ]

    static let themeRoles =
        TestFlow(
            "theme-roles",
            title: "Headings carry a level and a role, sections a band: the theme's vocabulary as attributes",
            tags: ["html", "attributes"]
        ) {
            let footer = [HTML.heading(.h2, role: .minor, ["class": "foot"]) { HTML.text("Werkgebied") }].snippet(options: .Defaults.minified())
            try Expect.equal(footer, "<h2 class=\"foot\" data-type=\"minor\">Werkgebied</h2>", "role.heading")
            let statement = [HTML.text(role: .statement) { HTML.text("Weer gewoon wandelen.") }].snippet(options: .Defaults.minified())
            try Expect.equal(statement, "<p data-type=\"statement\">Weer gewoon wandelen.</p>", "role.text")
            let band = [HTML.band(.quiet, ["data-band": "loud"]) {}].snippet(options: .Defaults.minified())
            try Expect.equal(band, "<section data-band=\"quiet\"></section>", "role.band-wins")
            try Expect.equal(HTML.HeadingLevel.h3.tag, .h3, "role.level-tag")
            return []
        }

    static let classMerge =
        TestFlow(
            "class-merge",
            title: "Merging classes joins them into one class attribute",
            tags: ["html", "attributes"]
        ) {
            var attrs: HTMLAttribute = ["class": "card", "id": "a"]
            attrs.merge(["class": "card--soft card"])
            attrs.merge(["data-tone": "inverse"])
            let html = [HTML.el(.div, attrs)].snippet(options: .Defaults.minified())
            try Expect.equal(html, "<div class=\"card card--soft\" id=\"a\" data-tone=\"inverse\"></div>", "merge.one-class")
            try Expect.equal(attrs.classList, ["card", "card--soft"], "merge.class-list")

            var empty = HTMLAttribute()
            empty.merge(["class": "x"])
            try Expect.equal(empty.value(for: "class"), "x", "merge.first-class")

            return []
        }

    static let tagVocabulary =
        TestFlow(
            "tag-vocabulary",
            title: "HTMLTag names round-trip, custom tags compare by name, void tags render without a close",
            tags: ["html", "elements"]
        ) {
            for tag in HTMLTag.known {
                try Expect.equal(HTMLTag(name: tag.name), tag, "tag.roundtrip.\(tag.name)")
            }
            try Expect.equal(HTMLTag(name: "DIV"), .div, "tag.case-insensitive")
            try Expect.equal(HTMLTag(name: "linearGradient"), .linearGradient, "tag.svg-camel-case")
            try Expect.equal(HTMLTag(name: "x-card"), .custom("x-card"), "tag.custom")
            try Expect.equal(HTMLTag.custom("div"), .div, "tag.custom-equals-known")
            try Expect.equal(HTMLTag.heading(0), .h1, "tag.heading.low")
            try Expect.equal(HTMLTag.heading(3), .h3, "tag.heading")
            try Expect.equal(HTMLTag.heading(9), .h6, "tag.heading.high")
            try Expect.equal(HTMLTag.h4.headingLevel, 4, "tag.heading-level")

            let html = [
                HTML.el(.br),
                HTML.el(.custom("x-card")) { HTML.text("a") },
                HTML.el(.`var`) { HTML.text("n") },
            ].snippet(options: .Defaults.minified())
            try Expect.equal(html, "<br><x-card>a</x-card><var>n</var>", "tag.render")

            return []
        }

    static let timeElement =
        TestFlow(
            "time-element",
            title: "HTML.time carries the machine-readable datetime and readable content",
            tags: ["html", "elements"]
        ) {
            let document = HTMLDocument(
                attributes: .empty,
                body: [
                    HTML.time(datetime: "2022-06-14", ["class": "date"]) {
                        HTML.text("14 juni 2022")
                    },
                ]
            )
            let html = document.render(default: .minified)

            try Expect.true(html.contains("<time"), "time.tag")
            try Expect.true(html.contains("datetime=\"2022-06-14\""), "time.datetime")
            try Expect.true(html.contains("class=\"date\""), "time.attributes")
            try Expect.true(html.contains(">14 juni 2022</time>"), "time.content")

            return []
        }

    static let serializationPolicy =
        TestFlow(
            "serialization-policy",
            title:
                "HTML render options describe textual representation only",
            tags: [
                "html",
                "rendering",
                "serialization",
            ]
        ) {
            Step(
                "pretty preset controls formatting"
            ) {
                let options =
                    HTMLRenderOptions
                        .Defaults
                        .pretty()

                try Expect.equal(
                    options.indentation,
                    true,
                    "serialization.pretty.indentation"
                )

                try Expect.equal(
                    options.newlineSeparated,
                    true,
                    "serialization.pretty.newlines"
                )

                try Expect.equal(
                    options.indentStep,
                    4,
                    "serialization.pretty.indent-step"
                )
            }

            Step(
                "minified preset controls formatting"
            ) {
                let options =
                    HTMLRenderOptions
                        .Defaults
                        .minified()

                try Expect.equal(
                    options.indentation,
                    false,
                    "serialization.minified.indentation"
                )

                try Expect.equal(
                    options.newlineSeparated,
                    false,
                    "serialization.minified.newlines"
                )

                try Expect.equal(
                    options.indentStep,
                    0,
                    "serialization.minified.indent-step"
                )
            }
        }

    static let semanticContentParity =
        TestFlow(
            "semantic-content-parity",
            title:
                "Serializer formatting choices do not decide whether semantic content exists",
            tags: [
                "html",
                "serialization",
                "parity",
            ]
        ) {
            Step(
                "pretty and minified preserve the same document content"
            ) {
                let document =
                    HTMLDocument(
                        attributes:
                            .empty,
                        body: [
                            HTMLText(
                                "semantic-content"
                            ),
                        ]
                    )

                let pretty =
                    document
                        .render(
                            default:
                                .pretty
                        )

                let minified =
                    document
                        .render(
                            default:
                                .minified
                        )

                try Expect.equal(
                    pretty.contains(
                        "semantic-content"
                    ),
                    true,
                    "serialization.pretty-content"
                )

                try Expect.equal(
                    minified.contains(
                        "semantic-content"
                    ),
                    true,
                    "serialization.minified-content"
                )

                try Expect.equal(
                    pretty
                        .replacingOccurrences(
                            of:
                                "\n",
                            with:
                                ""
                        )
                        .replacingOccurrences(
                            of:
                                "    ",
                            with:
                                ""
                        )
                        .contains(
                            "semantic-content"
                        ),
                    minified.contains(
                        "semantic-content"
                    ),
                    "serialization.content-existence-parity"
                )
            }
        }

    static let plainTextCollection =
        TestFlow(
            "plain-text-collection",
            title:
                "HTML-local analysis consumes the supplied tree without environment projection",
            tags: [
                "html",
                "plaintext",
                "semantic",
            ]
        ) {
            Step(
                "collect supplied semantic text"
            ) {
                let nodes:
                    HTMLFragment =
                [
                    HTMLText(
                        "alpha"
                    ),

                    HTMLText(
                        " beta"
                    ),
                ]

                try Expect.equal(
                    nodes.plaintext(),
                    "alpha beta",
                    "plaintext.content"
                )
            }
        }
}
