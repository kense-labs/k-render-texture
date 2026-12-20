# k-render-texture

K1470 · 纹理上传与采样 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K GPU 纹理上传步长对齐与暂存缓冲校验器，按 256 字节行对齐计算上传字节数并在设备丢失或暂存不足时拒绝。

## 架构与安装

根门面 [`render_texture.k`](render_texture.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import render_texture;`：

```sh
k add kense-labs/k-render-texture --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](render_texture.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：纹理尺寸、每像素字节、暂存容量与设备失效标志共 24 组纹理上传验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
