namespace render_texture_core;

import std;

inline fn aligned_pitch(w: i64, bpp: i64) -> i64 {
    return ((w * bpp + 255) / 256) * 256;
}
