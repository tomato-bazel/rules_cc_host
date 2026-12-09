#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"
revision=$(git rev-parse --verify HEAD)
[[ "$revision" =~ ^[0-9a-f]{40}$ ]]

marker='local_path_override(module_name = "rules_cc_host", path = "..")'
grep -Fxq "$marker" MODULE.bazel
temporary=$(mktemp ./MODULE.bazel.XXXXXX)
trap 'rm -f "$temporary"' EXIT
awk -v marker="$marker" -v revision="$revision" '
    $0 == marker {
        print "git_override("
        print "    module_name = \"rules_cc_host\","
        print "    remote = \"https://github.com/tomato-bazel/rules_cc_host.git\","
        print "    commit = \"" revision "\","
        print ")"
        next
    }
    { print }
' MODULE.bazel > "$temporary"
mv "$temporary" MODULE.bazel
