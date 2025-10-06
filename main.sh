#!/bin/sh
export SOURCE_URL="https://www.felixcloutier.com/x86/"
export HTML2MD="html-to-markdown"
export MD2MAN="ts-md2man"

# -- Download
if ! find online-data -mindepth 1 -maxdepth 1 | read; then
    wget \
        --directory-prefix online-data/ \
        --restrict-file-names=windows,ascii \
        --recursive \
        "$SOURCE_URL"
else
    echo "HTML files (online-data/) found." \
         "Download step will be skipped," \
         "Remove them to force."
fi

# -- Format Conversion
function do_html2md() {
    i="$1"

    I_BASENAME="$(basename $i)"
    ${HTML2MD} "$i" > "data/${I_BASENAME}.md"

    echo "Generated '${I_BASENAME}.md'."
}

function do_md2man() {
    i="$1"

    ${MD2MAN} "$i" > "${i//md/2inst}"

    echo "Generated '${i//md/2inst}'."
}

export -f do_html2md
export -f do_md2man

if ! find data -type f -path 'data/*.md' | read; then
    find online-data -type f -path 'online-data/*/x86/*' -print0 \
        | parallel --line-buffer -0 do_html2md {}
else
    echo "Markdown (.md) files found." \
         "Transpilation step will be skipped." \
         "Remove them to force."
fi

if ! find data -type f -path 'data/*.2inst' | read; then
    find data -type f -path 'data/*.md' -print0 \
        | parallel --line-buffer -0 do_md2man {}
    # -- Splitting
    # Some instructions share pages.
    # There are stored online such as "vscatterdps:vscatterdpd:vscatterqps:vscatterqpd",
    #  however ":" is converted to "%3A" on disk.
    # For these pages, we want seperate manpages such that
    #  the first instruction name becomes the real manpage and the rest soft link to it.
    echo -n "Generating links and renaming... "
    pushd data &> /dev/null
    for i in *.2inst; do
        if ! grep "%3A" <<< "$i" &> /dev/null; then
            continue
        fi

        I_BASENAME="$(basename $i)"
        CONCRETE_PAGE_NAME="$(sed 's/\([^%]\)%3A.*/\1/' <<< ${I_BASENAME})"

        mv "$i" "${CONCRETE_PAGE_NAME}.2inst"

        while IFS= read -r INSTRUCTION; do
            ln --symbolic --relative "${CONCRETE_PAGE_NAME}.2inst" "${INSTRUCTION}.2inst" &> /dev/null
        done < <(printf '%s\n' "$I_BASENAME" | sed 's/%3A/\n/g;s/\.2inst//' | tail -n +2)
    done
    popd &> /dev/null
    echo "Done."
else
    echo "Manpage (.2inst) files found." \
         "Transpilation step will be skipped." \
         "Remove them to force."
fi
