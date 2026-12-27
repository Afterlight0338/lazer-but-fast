#!/usr/bin/env bash
# Checks out osu + osu-framework at the commits the patchset is based on, applies it, and links them together.
# usage: mobile/prepare.sh <workdir> <baseline|patched>
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
work="${1:?workdir}"
variant="${2:?baseline or patched}"

framework_commit=5b63f685ccf45aaecb2bbd89d49f702ac2ffe022
osu_commit=fbbb469a0f91864804a1bd2b1f39a03b020a8add

fetch() {
    git init -q "$work/$1"
    git -C "$work/$1" fetch -q --depth 1 "https://github.com/ppy/$1" "$2"
    git -C "$work/$1" checkout -q FETCH_HEAD
}

apply() {
    local repo="$1" patch="$2"
    shift 2
    echo "$repo: $(basename "$patch")"
    git -C "$work/$repo" apply --index --whitespace=nowarn "$@" "$patch"
}

mkdir -p "$work"
fetch osu-framework "$framework_commit"
fetch osu "$osu_commit"

if [[ "$variant" == patched ]]; then
    for p in "$root"/patches/osu-framework/*.patch; do
        case "$(basename "$p")" in
            # The SDL_GPU renderer needs shaderc and SDL_shadercross, which have no iOS builds yet.
            0023-*) continue ;;
            0025-*) apply osu-framework "$p" --exclude='osu.Framework/Graphics/SdlGpu/*' ;;
            *) apply osu-framework "$p" ;;
        esac
    done

    for p in "$root"/patches/osu/*.patch; do
        case "$(basename "$p")" in
            0019-*) continue ;;
            *) apply osu "$p" ;;
        esac
    done
fi

for repo in osu-framework osu; do
    for p in "$root"/mobile/patches/"$repo"/*.patch; do
        [[ -e "$p" ]] || continue
        # *.patched.patch only makes sense on top of the patchset.
        [[ "$variant" == baseline && "$p" == *.patched.patch ]] && continue
        apply "$repo" "$p"
    done
done

(cd "$work/osu" && sh ./UseLocalFramework.sh)
