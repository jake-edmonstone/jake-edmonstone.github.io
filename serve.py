"""Run python serve.py [port] from the repository root to preview the Typst site."""

import argparse
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
import re
import subprocess
from urllib.parse import urlsplit


class Preview(SimpleHTTPRequestHandler):
    def send_head(self):
        path = urlsplit(self.path).path
        if path in ("/", "/index.html"):
            result = subprocess.run(
                ["typst", "compile", "--root", ".", "--features", "html",
                 "--format", "html", "index.typ", "-"],
                capture_output=True,
            )
            if result.returncode:
                self.reply(500, "text/plain", result.stderr)
            else:
                self.reply(200, "text/html", result.stdout)
            return None

        if path == "/robots.txt":
            return super().send_head()

        if not path.startswith(("/images/", "/documents/")) or ".." in Path(path).parts:
            self.send_error(404)
            return None
        file = Path(self.translate_path(self.path))
        if not file.is_file() or not file.resolve().is_relative_to(Path(path.split("/")[1]).resolve()):
            self.send_error(404)
            return None

        # Safari requests MP4 byte ranges during playback and seeking.
        match = re.fullmatch(r"bytes=(\d+)-(\d*)", self.headers.get("Range", ""))
        if file.suffix == ".mp4" and match:
            size = file.stat().st_size
            start = int(match[1])
            end = min(int(match[2] or size - 1), size - 1)
            if start > end:
                self.send_error(416)
                return None
            with file.open("rb") as video:
                video.seek(start)
                self.reply(206, "video/mp4", video.read(end - start + 1),
                           f"bytes {start}-{end}/{size}")
            return None
        return super().send_head()

    def reply(self, status, mime, data, byte_range=None):
        self.send_response(status)
        self.send_header("Content-Type", mime)
        self.send_header("Content-Length", str(len(data)))
        self.send_header("Cache-Control", "no-store")
        if byte_range:
            self.send_header("Accept-Ranges", "bytes")
            self.send_header("Content-Range", byte_range)
        self.end_headers()
        if self.command != "HEAD":
            self.wfile.write(data)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("port", nargs="?", type=int, default=8000)
    port = parser.parse_args().port
    with ThreadingHTTPServer(("127.0.0.1", port), Preview) as server:
        print(f"Preview at http://127.0.0.1:{port}/ — save and refresh to rebuild.")
        try:
            server.serve_forever()
        except KeyboardInterrupt:
            pass
