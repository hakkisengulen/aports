#!/bin/sh
# Compile hunspell dictionaries into neovim's binary format.
# Use this with, e.g.: `setlocal spelllang=es_AR,en_gb`.

set -e

# grep: nvim can't handle variants (e.g.: -large).
# sed: remove extension, remove region, remove variant.
# tr: convert to lowercase.
languages=$(
	find /usr/share/hunspell -name '*.dic' -exec basename {} \; |
		grep -v -- - |
		sed 's|\.dic$||; s|_.*||; s|-.*||' |
		tr '[:upper:]' '[:lower:]' |
		sort -u
)

for nvim_lang in $languages; do
	dict_files=""
	for dic in /usr/share/hunspell/"$nvim_lang"*.dic; do
		case "$(basename "$dic")" in
		*-*) continue ;;
		esac
		dict_files="$dict_files ${dic%.*}"
	done

	nvim --headless \
		-c "mkspell! /usr/share/nvim/site/spell/$nvim_lang $dict_files" \
		-c "quit"
done
