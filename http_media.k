namespace http_media;
import std;
inline fn media_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; } if rc == 1 { return "invalid asset name"; } return "signature conflicts with extension";
}
inline fn extension(ext: const u8[:]) -> const u8[:] {
    if ext == "tgz" || ext == "gz" { return "application/gzip"; }
    if ext == "tar" { return "application/x-tar"; } if ext == "zip" { return "application/zip"; }
    if ext == "json" { return "application/json"; } if ext == "yaml" || ext == "yml" { return "application/yaml"; }
    if ext == "wasm" { return "application/wasm"; } if ext == "txt" || ext == "log" { return "text/plain; charset=utf-8"; }
    if ext == "css" { return "text/css; charset=utf-8"; } if ext == "html" || ext == "htm" { return "text/html; charset=utf-8"; }
    if ext == "js" || ext == "mjs" { return "text/javascript; charset=utf-8"; }
    if ext == "png" { return "image/png"; } if ext == "jpg" || ext == "jpeg" { return "image/jpeg"; }
    if ext == "svg" { return "image/svg+xml"; } if ext == "pdf" { return "application/pdf"; }
    return "";
}
inline fn signature(prefix: const u8[:]) -> const u8[:] {
    if starts_with(prefix, "\x1f\x8b\x08") { return "application/gzip"; }
    if starts_with(prefix, "PK\x03\x04") || starts_with(prefix, "PK\x05\x06") { return "application/zip"; }
    if starts_with(prefix, "\x89PNG\r\n\x1a\n") { return "image/png"; }
    if starts_with(prefix, "\xff\xd8\xff") { return "image/jpeg"; }
    if starts_with(prefix, "\0asm\x01\0\0\0") { return "application/wasm"; }
    if starts_with(prefix, "%PDF-") { return "application/pdf"; }
    return "";
}
// Use a decoded file name. Only known binary signatures can override an unknown suffix.
fn guess_type(name: const u8[:], prefix: const u8[:], strict: bool, out: u8[>..]&) -> i64 {
    if name.len == 0 || name.len > 4096 || ends_with(name, "/") { return 1; }
    var dot: i64 = -1; var base = 0;
    for i in name.len {
        let c = name[i]; if c < 32 || c == 127 || c == 92 { return 1; }
        if c == 47 { base = i + 1; dot = -1; } else if c == 46 { dot = i; }
    }
    var ext = str(""); if dot > base { for c in name[dot + 1..] { ext.push(if c >= 65 && c <= 90 { c + 32 } else { c }); } }
    let known = extension(ext); let magic = signature(prefix);
    if strict && known.len != 0 && magic.len != 0 && known != magic { return 2; }
    let mime = if known.len != 0 { known } else { if magic.len != 0 { magic } else { "application/octet-stream" } };
    out.clear(); out.append(mime); return 0;
}
