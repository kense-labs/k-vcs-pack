# k-vcs-pack

K0937 · 压缩对象包读取 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Git 压缩对象包（PACK v2）对象头解码器，解析首字节类型（commit/tree/blob/tag/ofs_delta/ref_delta）与变长大小，拒绝非法类型 0 与 5。

## 架构与安装

根门面 [`vcs_pack.k`](vcs_pack.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import vcs_pack;`：

```sh
k add kense-labs/k-vcs-pack --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](vcs_pack.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：全部 8 种对象类型码（0..7）× 续字节标志共 32 组对象头解码校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
