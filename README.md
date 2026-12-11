# ylab-nanopore-analysis

[English](#english) | [中文](#中文)

## 中文

### 项目简介

`ylab-nanopore-analysis` 发布纳米孔电流信号处理的 MATLAB 程序 `YlabNanopore`。该程序基于 MATLAB App Designer，提供图形化界面完成数据导入、滤波、基线校正、事件检测、统计分析和结果导出。面向科研可重复性与教学参考；`test/` 目录附带 4 个 ABF 文件，仅用于流程验证，请勿作为论文原始数据引用。

主要功能：

- 数据导入：`.abf`、`.xls`、`.xlsx`、`.csv`
- 预处理：4 阶 Butterworth 低通滤波 + `filtfilt` 零相位滤波
- 基线方法：`linear_fit`、`gaussian_smooth`、`dynamic_median`
- 事件检测模式：手动（交互式选区与阈值）、线性基线、高斯基线、固定阈值窗口；支持自适应阈值序列、事件边界搜索与相邻事件合并
- 统计量：事件幅度、驻留时间、电压分组统计、信噪比（SNR）
- 结果导出：波形分页图、检测汇总图、散点图、直方图、Excel 数据表、MAT 文件（含逐事件波形）

### 目录结构

```text
ylab-nanopore-analysis/
├── src/
│   └── YlabNanopore.m        # 主程序：MATLAB App Designer 类
├── examples/
│   └── README.md             # 最小 CSV 示例与数据格式说明
├── test/
│   ├── Test01.abf            # ABF 测试文件（4 个，各 15,005,632 字节）
│   ├── Test02.abf
│   ├── Test03.abf
│   ├── Test04.abf
│   └── README.md             # 文件清单、大小与 SHA-256
├── CONTRIBUTING.md           # 贡献指南
├── CHANGELOG.md              # 版本记录
└── LICENSE                   # MIT 许可证
```

### 环境要求

- MATLAB：开发/验证环境为 R2024b；代码使用 `uistyle`、`readmatrix` 等较新接口，建议使用 R2020b 或更高版本。
- 工具箱：`butter`、`filtfilt` 来自 Signal Processing Toolbox。
- ABF 读取：需自行安装 MATLAB File Exchange 上的 `abfload`，并将其所在目录加入 MATLAB 路径。CSV/XLS/XLSX 路径不需要该函数。
- 除 `test/` 下 4 个 ABF 测试文件外，不随仓库发布任何实验数据。

### 安装与启动

```bash
git clone https://github.com/huyong1369/ylab-nanopore-analysis.git
cd ylab-nanopore-analysis
```

MATLAB 命令行：

```matlab
addpath(genpath('src'))
YlabNanopore        % 启动图形界面
```

### 使用流程

1. 在界面中点击 **Select folder** 选择数据目录；程序扫描目录下的 `*.abf`、`*.xls`、`*.xlsx`、`*.csv`。
2. 在文件列表中勾选待处理文件；设置低通截止频率、基线方法、阈值倍数、检测模式等参数。
3. 点击 **Confirm parameters** 确认参数，用 **Effect Preview** 检查滤波与阈值效果。
4. 运行事件检测；在 **Event Visualization** 标签页查看波形、幅度分布、驻留时间分布及散点图。
5. 保存结果；输出目录生成 Excel、MAT 与图片文件。

### 算法模块索引

源码为单个 App Designer 类文件 [`src/YlabNanopore.m`](src/YlabNanopore.m)。按数据流梳理如下；表中函数为各模块入口，完整方法列表见源文件中的 `%%` 分节注释。

| 阶段 | 作用 | 主要函数 | 输入 → 输出 |
| --- | --- | --- | --- |
| 参数管理 | 初始化默认值、从界面读取参数并校验 | `initializeDefaultParamsno_2`、`updateParamsFromControlsno_2`、`validateParamsno_2` | UI 控件 → `app.EventParams` |
| 数据导入 | 扫描目录、读取 ABF/CSV/XLSX、识别单位与电压 | `loadMultiFormatFilesno_2`、`loadCurrentFileno_2`、`parseUnitsFromFile`、`extractVoltageFromFilenameno_2` | 文件路径 → `EventCurrentRawData`、`EventCurrentTime`、`EventCurrentFS` |
| 预处理与基线 | 低通滤波、三种基线估计 | `preprocessCurrentDatano_2`、`applyLowpassFilterno_2`、`calculateBaselineno_2`、`baselineGaussSmoothno_2`、`baselineDynamicMedianno_2` | 原始电流 → 滤波电流 + 基线 |
| 事件检测 | 自适应阈值序列、峰值和幅度、事件边界定位；手动/线性/高斯/窗口四种模式 | `performEventDetectionno_2`、`detectEventsWithAdaptiveThresholdSequenceno_2`、`calculatePeakAndAmplitudeno_2`、`findEventBoundariesno_2`、`manualDetectionno_2`、`linearDetectionno_2`、`gaussianDetectionno_2`、`windowDetectionno_2` | 电流 + 基线 + 参数 → `events` 结构体 |
| 可视化 | 原始数据、检测效果、波形分页、散点/直方图、边际直方图 | `updateOriginalDataDisplayno_2`、`updateEventDetectionDisplayno_2`、`generateMultiFileWaveformImageno_2`、`generateSummaryPlotno_2`、`plotMarginalHistogramno_2` | `events` → 图像 |
| 结果与导出 | Excel 数据表、MAT（含逐事件波形）、检测汇总图 | `saveEventDataToExcelno_2`、`saveTargetFormatEventMATno_2`、`generateDetectionSummaryImageWithProgressno_2` | `events` → `.xlsx` / `.mat` / `.png` |
| 批量处理 | 单文件与多文件流程编排 | `processSingleFileno_2`、`processAllSelectedFilesno_2` | 文件列表 → 汇总结果 |
| 界面交互 | 阈值拖拽、区域锁定、直方图分箱调整等回调 | `mouseClickno_2`、`updateSliderThresholdno_2`、`lockRegionsno_2`、`Adjustthebin2ButtonPushed`、`checkall2ValueChanged` | 用户操作 → 参数/显示更新 |

**建议阅读顺序**：`classdef` 属性区 → `initializeDefaultParamsno_2` → `loadCurrentFileno_2` → `performEventDetectionno_2` → `saveEventDataToExcelno_2`。

> 函数名中的 `no_2` 是历史后缀，当前版本保留原样，避免破坏 App Designer 回调绑定；后续版本拟统一移除。

### 输入数据格式

- **CSV / XLS / XLSX**：第 1 列为时间，第 2 列为电流。表头中的 `Time_s` / `Time_ms`、`Current_nA` / `Current_pA` 等用于单位识别（无法识别时默认秒与 nA）。采样率由时间列差分估计；表格文件不含电压信息，电压记为 0。
- **ABF**：由 `abfload` 读取，第 1 通道为电流；若存在第 2 通道则按电压处理。缺少电压通道时，程序尝试从文件名中的数字提取电压。

### 输出结果

- `<folder>_events_data.xlsx`：`Event_Data`（`Event_ID`、`Amplitude_nA`、`Dwell_Time_ms`、`Voltage_mV`）、`Statistics`、`Voltage_Statistics` 三个工作表。
- `<folder>_events.mat`：`event_data.info` / `event_data.events` / `event_data.waveforms`，以 `-v7.3` 保存。
- PNG 图片：事件波形分页图、检测汇总图、散点与直方图。

最小 CSV 示例见 [`examples/README.md`](examples/README.md)；ABF 测试文件见 [`test/README.md`](test/README.md)。

### 许可与致谢

MIT License。代码用于学术参考，使用前请自行确认实验数据、署名与所在单位发布规定。问题与建议请通过 GitHub Issues 提出。

## English

`ylab-nanopore-analysis` contains a MATLAB App Designer application (`YlabNanopore`) for nanopore current-signal processing: multi-format import, low-pass filtering, baseline correction, event detection, statistics, and figure/table export.

Requirements: MATLAB R2024b (R2020b+ recommended), Signal Processing Toolbox, and `abfload` from MATLAB File Exchange for ABF files. Four ABF files under `test/` are provided for workflow validation only; do not cite them as research data.

```matlab
addpath(genpath('src'))
YlabNanopore
```

See `examples/README.md` for a minimal two-column CSV example. Licensed under MIT.
