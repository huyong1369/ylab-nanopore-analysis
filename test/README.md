# ABF 测试文件

本目录的 4 个 ABF 文件按原文件名从本地 `Test` 目录复制，未做内容修改。用途仅为验证 ABF 导入、滤波、事件检测与导出流程；请勿作为论文原始数据引用。

| 文件 | 字节数 | SHA-256 |
| --- | ---: | --- |
| `Test01.abf` | 15,005,632 | `524749ddd4f4dc3b7a7017a299c3d92a0af51fe7a0c3e46321611404267563d1` |
| `Test02.abf` | 15,005,632 | `85c3adfbe3480b1eac3268cc0039e535011d2fdc2d6a2b071830e6fd90659f62` |
| `Test03.abf` | 15,005,632 | `4044381b2d9201e1b797f27cb1bbb90920443fc8ac1c778cb947afa454dff30b` |
| `Test04.abf` | 15,005,632 | `f5066bbec57b82a9e53b54dd0426d41b237994852ad41805872c719ec020f0bd` |

## 使用

1. 安装 `abfload`（MATLAB File Exchange），将其目录加入 MATLAB 路径。
2. 在 App 中选择本目录，勾选一个或多个 ABF 文件。
3. 运行检测流程，确认输出 Excel、MAT 和图片文件正常生成。

ABF 文件中的电压与单位信息由 `abfload` 返回的头信息解析；细节见 `src/YlabNanopore.m` 中的 `loadCurrentFileno_2`。
