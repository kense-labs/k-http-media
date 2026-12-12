import std;
import http_media from "..";
fn main() {
    var out = str("old");
    assert(http_media::guess_type("charts/app.tar.GZ", "\x1f\x8b\x08", true, out) == 0 && out[..] == "application/gzip");
    assert(http_media::guess_type("bad.html", "\x89PNG\r\n\x1a\n", true, out) == 2 && out[..] == "application/gzip");
    assert(http_media::guess_type("asset", "<html>", true, out) == 0 && out[..] == "application/octet-stream");
    assert(http_media::guess_type("a.yaml", "", true, out) == 0 && out[..] == "application/yaml");
    assert(http_media::guess_type("chart.tgz\n", "", true, out) == 1 && out[..] == "application/yaml");
    assert(http_media::guess_type("noext", "\0asm\x01\0\0\0", true, out) == 0 && out[..] == "application/wasm");
    print("E2E OK");
}
