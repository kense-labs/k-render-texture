namespace render_texture;

import std;
import .internal.render_texture_core;

struct TextureUploadSpec {
    width:         i64  = 64,
    height:        i64  = 4,
    bpp:           i64  = 4,
    staging_bytes: i64  = 1024,
    device_lost:   bool = false,
}

struct UploadResult {
    ok:          bool = false,
    rc:          i64  = 0,
    row_pitch:   i64  = 0,
    total_bytes: i64  = 0,
}

inline fn texture_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "device_lost"; }
    if rc == 2 { return "invalid_texture_dimensions"; }
    if rc == 3 { return "staging_buffer_too_small"; }
    return "unknown_error";
}

inline fn upload_texture(req: TextureUploadSpec&) -> UploadResult {
    if req.device_lost {
        return UploadResult { ok: false, rc: 1, .. };
    }
    if req.width <= 0 || req.height <= 0 || req.width > 8192 || req.height > 8192 || (req.bpp != 1 && req.bpp != 2 && req.bpp != 4 && req.bpp != 16) {
        return UploadResult { ok: false, rc: 2, .. };
    }
    let pitch = render_texture_core::aligned_pitch(req.width, req.bpp);
    let needed = pitch * req.height;
    if needed > req.staging_bytes {
        return UploadResult { ok: false, rc: 3, .. };
    }
    return UploadResult { ok: true, rc: 0, row_pitch: pitch, total_bytes: needed };
}
