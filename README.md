# Industrial Software Dataset

工业软件代码数据集 - 收集整理GitHub上优质的开源工业软件项目

## 📋 项目简介

本仓库致力于收集和整理GitHub上优质的开源工业软件代码库，为工业软件开发者、研究者和学习者提供一站式代码资源。

## 🏭 数据集结构

本数据集按应用领域划分为两大板块：

### 板块一：工业自动化（Industrial Automation）
涵盖工厂生产过程的监控、控制和信息化系统

| 类别 | 项目数 | 代表项目 |
|------|--------|----------|
| SCADA系统 | 4 | Rapid SCADA, SCADA-LTS, PyScada |
| MES系统 | 1 | qcadoo MES |
| PLC相关 | 6 | OpenPLC, Eclipse 4diac, Beremiz, TcOpen |
| 工业通信协议 | 10 | open62541, libplctag, IoTClient |
| IIoT平台 | 6 | ThingsBoard, StreamPipes, JetLinks |
| 边缘计算 | 4 | Shifu, Neuron |

### 板块二：工业设计与制造（Industrial Design & Manufacturing）
涵盖产品设计、工程仿真和制造工艺相关软件

| 类别 | 项目数 | 代表项目 |
|------|--------|----------|
| CAD图形平台 | 11 | FreeCAD, OpenSCAD, LibreCAD, BRL-CAD |
| CAE仿真 | 2 | OpenFOAM, FastCAE |
| EDA电子设计 | 1 | LibrePCB |
| 几何造型器 | 5 | OpenCASCADE, openNURBS, LNLib |
| 显示渲染器 | 3 | OpenSceneGraph, VTK, Mayo |
| 几何约束求解器 | 6 | SolveSpace, PlaneGCS |
| UI界面框架 | 2 | SARibbon, QtRibbonGUI |
| 空间数据索引 | 1 | libspatialindex |
| 数据格式 | 1 | IFC++ |
| 字体渲染 | 1 | FreeType |
| 计算几何 | 1 | CGAL |

## 🚀 快速开始

### 克隆完整仓库（包括所有子模块）

```bash
git clone --recursive https://github.com/YOUR_USERNAME/industrial-software-dataset.git
```

### 仅克隆主仓库

```bash
git clone https://github.com/YOUR_USERNAME/industrial-software-dataset.git
cd industrial-software-dataset
git submodule init
git submodule update
```

### 更新所有子模块

```bash
git submodule foreach git pull origin main
```

或使用脚本：

```bash
./scripts/update_all.sh
```

## 📊 项目统计

| 板块 | 分类数 | 项目数 |
|------|--------|--------|
| 工业自动化 | 6 | ~30 |
| 工业设计与制造 | 11 | ~35 |
| **总计** | **17** | **~65** |

## 📁 目录结构

```
industrial-software-dataset/
├── README.md
├── LICENSE
├── CONTRIBUTING.md
│
├── docs/                       # 文档目录
│   ├── OVERVIEW.md
│   ├── CATEGORIES.md
│   └── QUICKSTART.md
│
├── submodules/                 # Git子模块目录
│   ├── automation/             # 工业自动化
│   │   ├── scada/
│   │   ├── mes/
│   │   ├── plc/
│   │   ├── protocols/
│   │   ├── iiot-platforms/
│   │   └── edge/
│   └── design-manufacturing/   # 工业设计与制造
│       ├── cad/
│       ├── cae/
│       ├── eda/
│       ├── geometry-kernel/
│       ├── renderer/
│       ├── constraint-solver/
│       ├── ui-framework/
│       ├── spatial-index/
│       ├── data-format/
│       ├── font/
│       └── computational-geometry/
│
├── scripts/                    # 工具脚本
│   ├── add_submodules.sh
│   ├── update_all.sh
│   └── generate_metadata.py
│
└── data/                       # 元数据
    ├── projects.json
    └── categories.json
```

## 🤝 贡献指南

欢迎提交 Issue 或 Pull Request！

### 添加新项目

1. Fork 本仓库
2. 添加子模块：`git submodule add <repo_url> submodules/<category>/<project-name>`
3. 更新 `data/projects.json`
4. 提交 Pull Request

## 📄 许可证

本数据集采用 [CC BY 4.0](LICENSE) 许可证。

各子项目遵循其各自的许可证。

## 🙏 致谢

感谢所有开源项目贡献者！
