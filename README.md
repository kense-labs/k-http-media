# k-http-media

K0432 · 媒体类型识别 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

根据已解码文件名及二进制前缀选择媒体类型。支持 tgz、YAML、JSON、WASM 等常用后缀和六类二进制特征，严格模式拒绝已知冲突，其余未知内容回退为 application/octet-stream。未验证文件内容完整性或浏览器行为。

## 架构与安装

公开接口与实现位于 [`http_media.k`](http_media.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import http_media;`：

```sh
k add kense-labs/k-http-media --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](http_media.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：八种文件名、七种正文前缀和两种冲突策略，按独立类型表核对结果和错误保留。另测多重扩展名、空正文、控制字符、WASM 及未知 HTML 内容。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
