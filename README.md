# k-dsp-iir

K1564 · 递归滤波 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 一阶递归 IIR 低通滤波器，以千分比平滑系数 alpha 递归更新状态并拒绝不稳定极点(|1-alpha|>=1)。

## 架构与安装

根门面 [`dsp_iir.k`](dsp_iir.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import dsp_iir;`：

```sh
k add kense-labs/k-dsp-iir --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](dsp_iir.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：滤波系数 alpha(-10..1100)与阶跃/静音样本共 24 组 IIR 验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
