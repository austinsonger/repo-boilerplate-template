#!/usr/bin/env bash
# Symlink .agents/skills (and skills-local) into agent-native skill dirs.
set -euo pipefail

AGENTS_DIR="$(cd "$(dirname "$0")/.." && pwd)"
REPO_ROOT="$(cd "$AGENTS_DIR/.." && pwd)"
TARGETS=(".claude/skills" ".cursor/skills")

for target_dir in "${TARGETS[@]}"; do
    mkdir -p "$REPO_ROOT/$target_dir"

    for source in skills skills-local; do
        for skill_dir in "$AGENTS_DIR/$source"/*/; do
            [ -d "$skill_dir" ] || continue
            name="$(basename "$skill_dir")"
            link_target="../../.agents/$source/$name"
            link_path="$REPO_ROOT/$target_dir/$name"

            if [ -L "$link_path" ]; then
                [ "$(readlink "$link_path")" = "$link_target" ] && continue
                rm "$link_path"
            elif [ -e "$link_path" ]; then
                echo "ERROR: $link_path exists but is not a symlink." >&2; exit 1
            fi

            ln -s "$link_target" "$link_path"
            echo "Linked: $target_dir/$name -> $link_target"
        done
    done

    # Prune symlinks into .agents/ whose source skill is gone (dangling).
    for link in "$REPO_ROOT/$target_dir"/*; do
        [ -L "$link" ] || continue
        case "$(readlink "$link")" in
            *.agents/*) [ -e "$link" ] || { rm "$link"; echo "Pruned: $target_dir/$(basename "$link")"; } ;;
        esac
    done
done
