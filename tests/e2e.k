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
    assert(render_texture::texture_diagnostic(0) == "ok");
    assert(render_texture::texture_diagnostic(1) == "device_lost");
    assert(render_texture::texture_diagnostic(2) == "invalid_texture_dimensions");
    assert(render_texture::texture_diagnostic(3) == "staging_buffer_too_small");
    assert(render_texture::texture_diagnostic(99) == "unknown_error");
    var cov_s_1 = render_texture::TextureUploadSpec { width: 10, height: 4, bpp: 4, staging_bytes: 1024, device_lost: true };
    let cov_r_1 = render_texture::upload_texture(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = render_texture::TextureUploadSpec { width: 0, height: 4, bpp: 4, staging_bytes: 1024, device_lost: false };
    let cov_r_2 = render_texture::upload_texture(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 2);
    print("E2E OK");
}
