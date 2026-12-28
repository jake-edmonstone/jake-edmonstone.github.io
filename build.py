"""Compile the site and share Typst's inline SVG glyphs across equations."""

from pathlib import Path
import re
import subprocess
import sys


# Match the simple path symbols emitted by Typst, leaving other SVGs alone.
SVG = re.compile(r'<svg style="overflow: visible;[^>]*>.*?</svg>', re.DOTALL)
SYMBOL = re.compile(
    r'<symbol id="(g[0-9A-F]{16,32})" overflow="visible">'
    r'<path d="([^"]+)"/></symbol>'
)
REFERENCE = re.compile(r'(<use (?:xlink:)?href="#)(g[0-9A-F]{16,32})"')


def compact_path(path):
    # A minus sign already separates numbers. Keep all coordinate precision.
    path = re.sub(r' (?=-)|(?<=[MmLlHhVvCcSsQqTtAaZz]) ', '', path)
    return re.sub(r'(?<![0-9.])0\.', '.', path)


def optimize(html):
    # SVG IDs are document-wide. Reserve existing IDs, including section anchors.
    reserved = set(re.findall(r'\bid="([^"]+)"', html))
    glyphs = {}
    next_id = 0

    def symbol(match):
        nonlocal next_id
        glyph, path = match.groups()
        if glyph in glyphs:
            if glyphs[glyph][1] != path:
                raise ValueError(f"Conflicting SVG definitions for {glyph}")
            return ""

        while f"g{next_id}" in reserved:
            next_id += 1
        name = f"g{next_id}"
        next_id += 1
        glyphs[glyph] = (name, path)
        return (f'<symbol id="{name}" overflow="visible">'
                f'<path d="{compact_path(path)}"/></symbol>')

    def reference(match):
        prefix, glyph = match.groups()
        if glyph not in glyphs:
            return match[0]
        return f'{prefix}{glyphs[glyph][0]}"'

    def equation(match):
        # Typst places the definitions after the uses in each equation.
        svg = SYMBOL.sub(symbol, match[0]).replace("<defs></defs>", "")
        return REFERENCE.sub(reference, svg)

    return SVG.sub(equation, html)


def build(source="index.typ", *, show_warnings=False):
    result = subprocess.run([
        "typst", "compile", "--root", ".", "--features", "html",
        "--format", "html", source, "-",
    ], capture_output=True, check=True)
    if show_warnings:
        sys.stderr.buffer.write(result.stderr)
    return optimize(result.stdout.decode("utf-8")).encode("utf-8")


if __name__ == "__main__":
    try:
        page = build(show_warnings=True)
        missing = build("404.typ", show_warnings=True)
    except subprocess.CalledProcessError as error:
        sys.stderr.buffer.write(error.stderr)
        sys.exit(error.returncode)
    Path("_site").mkdir(exist_ok=True)
    Path("_site/index.html").write_bytes(page)
    Path("_site/404.html").write_bytes(missing)
