# pass extensions - Password Store Extensions (https://pass-extension.org)
# Copyright (C) 2026 Alexandre Pujol <alexandre@pujol.io>
# SPDX-License-Identifier: GPL-3.0-or-later

org := "https://github.com/pass-extension"
slugs := `sed -n "s/^ *slug *= *'\(.*\)'.*/\1/p" hugo.toml | tr '\n' ' '`
pandoc := "pandoc --to html --shift-heading-level-by=1"
usage := "
See https://pass-extension.org for more information."

# Show this help message
help:
	@just --list --unsorted
	@printf "%s\n" "{{usage}}"

# Build the website
[group('site')]
build: fetch man
	@hugo --gc --minify

# Serve the website locally, with live reload
[group('site')]
serve: man
	@hugo server

# Clone, or update, the extension repositories into .ext/
[group('sources')]
fetch:
	#!/usr/bin/env bash
	set -euo pipefail
	repos=(https://git.zx2c4.com/password-store)
	for slug in {{slugs}}; do
		repos+=("{{org}}/pass-$slug");
	done
	for url in "${repos[@]}"; do
		dir=".ext/$(basename "$url")"
		if [[ -e "$dir/.git" ]]; then
			git -C "$dir" fetch --quiet --depth 1 origin HEAD
			git -C "$dir" reset --quiet --hard FETCH_HEAD
		else
			git clone --quiet --depth 1 "$url" "$dir"
		fi
	done

# Render every share/man/man1 page to HTML.
[group('sources')]
man:
	#!/usr/bin/env bash
	set -euo pipefail
	rm -rf .man && mkdir .man
	for f in .ext/*/share/man/man1/*.* .ext/password-store/man/pass.1; do
		name="$(basename "${f%.*}")"
		case "$f" in
			*.md) {{pandoc}} --from markdown -o ".man/$name.html" "$f" ;;
			*.1)
				[[ -e "${f%.*}.md" ]] && continue
				grep -q '^\.so ' "$f" && continue # alias of another page
				{{pandoc}} --from man -o ".man/$name.html" "$f" ;;
		esac
	done

# Remove all build artifacts and cloned sources
clean:
	@rm -rf .ext .man build public resources .hugo_build.lock
