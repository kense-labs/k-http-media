import std;
import http_media from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let filenames = ["a.TGZ", "v1.tar.gz", "config.JSON", "x.pNg", "x", "v1.gz/name", ".json", ""];
    let kinds = [1, 1, 2, 3, 0, 0, 0, 0]; let mimes = ["application/octet-stream", "application/gzip", "application/json", "image/png", "application/zip"];
    let data = ["", "\x1f\x8b\x08", "{}", "\x89PNG\r\n\x1a\n", "PK\x03\x04", "\x1f\x8b", "plain"]; let signatures = [0, 1, 0, 3, 4, 0, 0];
    var n = 0; for a in 8 { for b in 7 { for strict in 2 {
        var out = str("old"); let rc = http_media::guess_type(filenames[a], data[b], strict == 1, out);
        let kind = kinds[a]; let sig = signatures[b]; let selected = if kind != 0 { kind } else { sig };
        let ok = a < 7 && (strict == 0 || sig == 0 || kind == 0 || sig == kind);
        law(n, ok, rc == 0, out[..] == (if ok { mimes[selected] } else { "old" })); n += 1;
    } } }
}
