# k-business-coupon

K1887 · 优惠分配 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

订单行优惠券按比例分摊与余数兜底算法，严格保障各行分摊之和等于有效优惠总额且单行分摊不超过行原价。

## 架构与安装

根门面 [`business_coupon.k`](business_coupon.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import business_coupon;`：

```sh
k add kense-labs/k-business-coupon --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](business_coupon.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：不同行金额与优惠额（含超订单总额封顶与除不尽余数）共 16 组优惠分摊验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
