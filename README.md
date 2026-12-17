# SwiftHT

SwiftHT, or Swift Hyper Text, is a Swift 6 package for generating compact HTML and CSS with a result-builder DSL. For static websites, SwiftHT can produce zero-runtime-overhead output: plain HTML and CSS that can be served directly without PHP request-time execution or a React runtime/hydration cost in the browser. When pages are generated dynamically, release benchmarks show modest generation-time overhead compared with direct manual buffer writes, with static byte serving removing generation cost from the request path.

```swift
import SwiftHT

let page = HTDocument {
    Html(.lang("en")) {
        Head {
            Title { "SwiftHT" }
            Style {
                css("body") {
                    ("font-family", "system-ui")
                    ("margin", "2rem")
                }
            }
        }
        Body {
            Main {
                H1 { "Hello from SwiftHT" }
                P { "Text and attribute values are escaped automatically." }
            }
        }
    }
}

print(page.description)
```

## Documentation

The package includes a Swift-DocC catalog at `Sources/SwiftHT/SwiftHT.docc` with guides, examples, best practices, and a tutorial. In Xcode, choose **Product > Build Documentation** to view it.

The documentation is hosted on [docs.iteam.studio](https://docs.iteam.studio), iTeam's documentation website for published package and API references. The SwiftHT documentation is available directly at [docs.iteam.studio/docc/documentation/swiftht](https://docs.iteam.studio/docc/documentation/swiftht).

## Tests

The package requires Swift 6.3 or newer. Run the host tests on macOS, Linux, or Windows with `swift test`. Run benchmarks serially with `swift test --no-parallel --filter PerformanceBenchmarkTests`.

Open the package root in VS Code and install the recommended Swift extension. Use **Tasks: Run Task** for correctness tests, benchmarks, and the Embedded smoke test. In **Run and Debug**, select the host or Embedded smoke test. Use **Test Explorer** to debug individual Swift Testing tests.

The native Windows host tasks use SwiftPM's native build system. With Swift 6.4.2 on Windows ARM64, this lets the compiler find the Windows SDK headers from the Visual Studio developer shell.

Tests are grouped with Swift Testing suites so you can run focused subsets from Xcode's test navigator:

- `Smoke Rendering Tests`
- `Escaping and Raw HTML Integrity Tests`
- `Document and Builder Integrity Tests`
- `Attribute and Tag Integrity Tests`
- `CSS Integrity Tests`
- `Component and Type Erasure Integrity Tests`
- `Output Encoding Integrity Tests`
- `Performance Benchmark Tests`

For fast daily checks, run the smoke and integrity suites and skip `Performance Benchmark Tests`. Run `Performance Benchmark Tests` separately when you specifically want the benchmark output.

The repository includes two Xcode test plans:

- `SwiftHTIntegrityTest.xctestplan` for smoke and integrity suites.
- `SwiftHTPerformanceTest.xctestplan` for benchmark suites.

## Embedded Swift

On macOS, the VS Code Embedded tasks use the installed Swift.org toolchain via `xcrun --toolchain swift`. On Linux or in a VS Code WSL window, they use `swift` on the Linux `PATH`. Set `SWIFTHT_EMBEDDED_SWIFT` to an absolute compiler-driver path to choose a different toolchain. [Swift toolchain downloads](https://www.swift.org/install/)

From the package root on macOS or Linux, build and run the standalone smoke test with whole-module optimization:

```sh
sh .vscode/embedded-smoke.sh run
```

On native Windows, the Embedded tasks use `win-embedded-swift` to build a Windows executable. Open VS Code from a Visual Studio Developer PowerShell targeting your architecture, with `swiftc.exe` and the `win-embedded-swift` launcher on `PATH`. You can also set `SWIFTHT_WIN_EMBEDDED_SWIFT` to the full path of the launcher. Follow the tool's setup instructions for your Swift release. [win-embedded-swift](https://github.com/dot-iteam/win-embedded-swift)

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .vscode/embedded-smoke.ps1 run
```

To use SwiftHT in an Embedded Swift package, enable the `Embedded` experimental feature for both SwiftHT and its consumer. A release build with `-Xswiftc -enable-experimental-feature -Xswiftc Embedded` applies it to the Swift targets that SwiftPM builds.

Use `hyperBytes` for UTF-8 output in either mode. Embedded builds support the HTML and CSS builders, generic components, and buffered output. Use generic elements for composition in Embedded Swift. `hyperData`, `HTView`, the type-erased element wrappers, and direct HTML rendering of dictionaries are full Swift APIs. For CSS on Embedded targets, ordered property tuples keep rendering independent of the Swift Unicode data tables that string-keyed dictionaries may require.
