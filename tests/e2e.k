import std;
import render_texture from "..";

fn main() {
    var u = render_texture::TextureUploadSpec { width: 10, height: 4, bpp: 4, staging_bytes: 1024, device_lost: false };
    let r = render_texture::upload_texture(u);
    assert(r.ok && r.row_pitch == 256 && r.total_bytes == 1024);

    var small = render_texture::TextureUploadSpec { width: 10, height: 4, bpp: 4, staging_bytes: 768, device_lost: false };
    let e = render_texture::upload_texture(small);
    assert(!e.ok && e.rc == 3);
    assert(render_texture::texture_diagnostic(e.rc) == "staging_buffer_too_small");
    print("E2E OK");
}
