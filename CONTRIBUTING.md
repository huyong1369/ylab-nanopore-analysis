# 贡献指南

## 报告问题

通过 GitHub Issues 提交，并包含：

- MATLAB 版本、操作系统、相关工具箱版本
- 输入数据格式（ABF / CSV / XLSX）与采样率
- 复现步骤、完整报错信息、预期与实际结果

不要上传未发表或含敏感信息的原始记录。可用少量合成数据复现问题。

## 提交改动

1. Fork 仓库，创建功能分支：`git checkout -b fix/threshold-boundary`
2. 修改代码后，用示例 CSV 走通导入 → 检测 → 导出流程。
3. 提交信息遵循 [Conventional Commits](https://www.conventionalcommits.org/)：
   - `feat: add adaptive threshold export`
   - `fix: correct dwell time unit conversion`
   - `docs: clarify CSV column requirements`
   - `refactor: split baseline helpers`
   - `test: add synthetic step-event fixture`
4. 发起 Pull Request，说明改动目的、影响的函数和验证方式。

## 代码约定

- 保持 App Designer 回调签名与属性命名不变，避免破坏界面绑定。
- 数值单位在变量名或注释中标明（`_ms`、`_nA`、`_mV`、`fs`）。
- 对外部依赖（如 `abfload`）做存在性检查，给出可操作的错误提示。
- 不提交 `.asv`、临时 MAT 文件、编译产物或实验原始数据。

## 许可

提交即表示同意贡献内容按仓库 MIT License 发布。
