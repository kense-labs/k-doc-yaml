# k-doc-yaml

K 语言的工作流文档解析库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

从 kact 抽取工作流 YAML，增加键行号和重复键诊断。仅覆盖工作流子集，不作完整 YAML 规范承诺。

## 使用

```k
import doc_yaml from "kense-labs/k-doc-yaml@main";
```

[实际接口](doc_yaml.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为枚举两个小写单字符键各 a..h 的全部配对。重复键必须报错，其他映射保留两个值。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
