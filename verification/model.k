import std;
import render_texture from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let stgs: i64[3] = [768, 1024, 2048];
    for si in 0..3 {
        for lost in 0..2 {
            for w_ok in 0..2 {
                let w: i64 = if w_ok == 1 { 10 } else { 0 };
                let stg = stgs[si];
                var u = render_texture::TextureUploadSpec { width: w, height: 4, bpp: 4, staging_bytes: stg, device_lost: lost == 1 };
                let res = render_texture::upload_texture(u);
                let exp = (lost == 0) && (w_ok == 1) && (stg >= 1024);
                let post = if exp {
                    res.rc == 0 && res.row_pitch == 256 && res.total_bytes == 1024
                } else {
                    res.rc > 0 && res.total_bytes == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
