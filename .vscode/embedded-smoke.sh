#!/bin/sh
set -eu

swift_command() {
    if [ -n "${SWIFTHT_EMBEDDED_SWIFT:-}" ]; then
        "$SWIFTHT_EMBEDDED_SWIFT" "$@"
    elif [ "$(uname -s)" = Darwin ]; then
        xcrun --toolchain swift swift "$@"
    else
        swift "$@"
    fi
}

scratch="$PWD/.build/embedded"
product=SwiftHTEmbeddedSmoke
action="${1:-run}"
set -- --scratch-path "$scratch" -c release \
    -Xswiftc -enable-experimental-feature -Xswiftc Embedded

case "$action" in
    run)
        swift_command run "$@" "$product"
        ;;
    build)
        swift_command build "$@" --product "$product"
        bin_path="$(swift_command build "$@" --show-bin-path)"
        ln -sfn "$bin_path/$product" "$scratch/$product"
        ;;
    *)
        echo "Usage: sh .vscode/embedded-smoke.sh [run|build]" >&2
        exit 2
        ;;
esac
