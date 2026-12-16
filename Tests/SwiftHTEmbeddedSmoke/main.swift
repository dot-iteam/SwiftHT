import SwiftHT

do {
    let showGreeting = true
    let page = HTDocument {
        Html(.lang("en")) {
            Head {
                Style {
                    css("p") {
                        ("color", "green")
                        ("margin", "0")
                    }
                    css("span", prop("display", "block"))
                }
            }
            Body {
                if showGreeting {
                    P(.title("\"café\" & tea")) {
                        "<\u{0301} & 🌍"
                    }
                } else {
                    P { "Hidden" }
                }
                for number in 1...2 {
                    Span { number }
                }
                RawHTML("<hr/>")
                Div {}
            }
        }
    }

    let expected = "<!doctype html><html lang=\"en\"><head><style>p{color:green;margin:0;}span{display:block;}</style></head>"
        + "<body><p title=\"&quot;café&quot; &amp; tea\">&lt;\u{0301} &amp; 🌍</p>"
        + "<span>1</span><span>2</span><hr/><div></div></body></html>"

    precondition(hyperBytes { page }.elementsEqual(expected.utf8), "Unexpected HTML bytes")
    precondition(page.description.utf8.elementsEqual(expected.utf8), "Unexpected HTML string")
    #if hasFeature(Embedded)
    print("SwiftHT Embedded smoke test passed")
    #else
    print("SwiftHT host smoke test passed")
    #endif
}
