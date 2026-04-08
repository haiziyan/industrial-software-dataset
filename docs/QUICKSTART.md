# Quick Start Guide

## 快速开始指南

### 1. 创建 GitHub 仓库

在 GitHub 上创建新仓库 `industrial-software-dataset`

### 2. 克隆并初始化

```bash
# 克隆仓库
git clone https://github.com/YOUR_USERNAME/industrial-software-dataset.git
cd industrial-software-dataset

# 复制文件到仓库
# - README.md
# - scripts/
# - data/

# 添加脚本执行权限
chmod +x scripts/*.sh

# 初始化 git
git add README.md scripts/ data/
git commit -m "Initial commit: Add scripts and metadata"
git push origin main
```

### 3. 添加子模块

```bash
# 执行批量添加脚本
./scripts/add_submodules.sh

# 提交子模块
git add .
git commit -m "Add all industrial software submodules"
git push origin main
```

### 4. 克隆完整数据集（给使用者）

```bash
# 克隆包含所有子模块的完整仓库
git clone --recursive https://github.com/YOUR_USERNAME/industrial-software-dataset.git

# 如果已经克隆了主仓库，单独拉取子模块
git submodule update --init --recursive
```

### 5. 更新子模块

```bash
# 更新所有子模块到最新版本
./scripts/update_all.sh
```

## 注意事项

1. **克隆时间**：由于包含大量子模块，完整克隆可能需要较长时间
2. **磁盘空间**：完整仓库可能需要数GB磁盘空间
3. **网络要求**：需要稳定的网络连接访问 GitHub
4. **License**：各子模块遵循各自的许可证，使用前请确认

## 常见问题

### Q: 如何只克隆特定类别的项目？

A: 可以手动选择性添加子模块，而不是运行完整脚本：

```bash
git submodule add https://github.com/FreeCAD/FreeCAD.git submodules/design-manufacturing/cad/freecad
```

### Q: 子模块克隆失败怎么办？

A: 可能是网络问题或仓库地址变更，可以：
1. 检查网络连接
2. 确认仓库地址是否有效
3. 使用代理或镜像站点

### Q: 如何添加新项目？

A: 
```bash
git submodule add <repo_url> submodules/<category>/<project-name>
# 更新 data/projects.json
git add .
git commit -m "Add new project: <project-name>"
```
