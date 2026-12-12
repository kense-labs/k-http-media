# k-http-media

K0432 · 媒体类型识别 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

根据已解码文件名及二进制前缀选择媒体类型。支持 tgz、YAML、JSON、WASM 等常用后缀和六类二进制特征，严格模式拒绝已知冲突，其余未知内容回退为 application/octet-stream。未验证文件内容完整性或浏览器行为。

## 使用与验证

在消费项目运行 `k add kense-labs/k-http-media` 和 `k lock`，然后在源码中使用 `import http_media;`。

[实现](http_media.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

八种文件名、七种正文前缀和两种冲突策略，按独立类型表核对结果和错误保留。另测多重扩展名、空正文、控制字符、WASM 及未知 HTML 内容。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
