# Jake Edmonstone

Edit `index.typ` to update the homepage. Each research entry includes its
own credits, date and links. Use ordinary Typst headings, lists and links
for new entries. Keep section IDs stable so existing bookmarks work.

`template.typ` handles HTML metadata, math rendering and the `demo` helper.
Typst embeds `style.css`, `demos.js` and the equations in one HTML file.
Both the preview server and production build use `build.py` to share repeated
SVG glyphs, shorten their IDs and compact paths without rounding coordinates.
This step uses only the Python standard library.

## Local development

Use Make, Typst 0.15.1 and Python 3.9+ for builds and previews.
Run these commands from the repository root.

| Command | Purpose |
| --- | --- |
| `make serve` | Preview at <http://127.0.0.1:8000/>. Save and refresh to recompile. |
| `make build` | Compile the homepage and copy the site assets into `_site/`. |
| `make check` | Build the site and check the compressed HTML size. |

Use `make serve PORT=9000` to change ports. Press Ctrl+C to stop the server.
The original `python serve.py 8000` command also works.

The HTML must stay below 14 KiB (14,336 bytes) after gzip compression.
This budget excludes headers, PDFs and videos. Typst's HTML export is
experimental, so use the same compiler version as CI.

## Publishing

Pull requests run `make check` without publishing. Pushes to `main` and
manual runs on `main` deploy the checked build through GitHub Pages.
Only the generated HTML, `documents/`, `images/` and `robots.txt` go into
the deployment. Keep generated files out of Git.
