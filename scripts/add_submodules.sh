#!/bin/bash

# ==============================================================================
# 工业软件数据集 - 批量添加Git子模块脚本
# ==============================================================================

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}================================================${NC}"
echo -e "${GREEN}   工业软件数据集 - 批量添加Git子模块${NC}"
echo -e "${GREEN}================================================${NC}"

# 创建目录结构
echo -e "\n${YELLOW}[1/3] 创建目录结构...${NC}"
mkdir -p submodules/automation/{scada,mes,plc,protocols,iiot-platforms,edge}
mkdir -p submodules/design-manufacturing/{cad,cae,eda,geometry-kernel,renderer,constraint-solver,ui-framework,spatial-index,data-format,font,computational-geometry}

# ==============================================================================
# 板块一：工业自动化（Industrial Automation）
# ==============================================================================
echo -e "\n${YELLOW}[2/3] 添加工业自动化板块子模块...${NC}"

# SCADA系统
echo -e "\n${GREEN}>>> SCADA系统${NC}"
git submodule add https://github.com/RapidScada/scada-v6.git submodules/automation/scada/rapid-scada 2>/dev/null || echo "  [跳过] rapid-scada 已存在"
git submodule add https://github.com/SCADA-LTS/scada-lts.git submodules/automation/scada/scada-lts 2>/dev/null || echo "  [跳过] scada-lts 已存在"
git submodule add https://github.com/pyscada/pyscada.git submodules/automation/scada/pyscada 2>/dev/null || echo "  [跳过] pyscada 已存在"
git submodule add https://github.com/GavinYellow/SharpSCADA.git submodules/automation/scada/sharp-scada 2>/dev/null || echo "  [跳过] sharp-scada 已存在"

# MES系统
echo -e "\n${GREEN}>>> MES系统${NC}"
git submodule add https://github.com/qcadoo/mes.git submodules/automation/mes/qcadoo-mes 2>/dev/null || echo "  [跳过] qcadoo-mes 已存在"

# PLC相关
echo -e "\n${GREEN}>>> PLC相关${NC}"
git submodule add https://github.com/thiagoralves/OpenPLC_v3.git submodules/automation/plc/openplc 2>/dev/null || echo "  [跳过] openplc 已存在"
git submodule add https://github.com/eclipse-4diac/4diac-ide.git submodules/automation/plc/eclipse-4diac 2>/dev/null || echo "  [跳过] eclipse-4diac 已存在"
git submodule add https://github.com/beremiz/beremiz.git submodules/automation/plc/beremiz 2>/dev/null || echo "  [跳过] beremiz 已存在"
git submodule add https://github.com/tcunit/TcUnit.git submodules/automation/plc/tcunit 2>/dev/null || echo "  [跳过] tcunit 已存在"
git submodule add https://github.com/TcOpenGroup/TcOpen.git submodules/automation/plc/tcopen 2>/dev/null || echo "  [跳过] tcopen 已存在"

# 工业通信协议
echo -e "\n${GREEN}>>> 工业通信协议${NC}"
git submodule add https://github.com/open62541/open62541.git submodules/automation/protocols/open62541 2>/dev/null || echo "  [跳过] open62541 已存在"
git submodule add https://github.com/FreeOpcUa/python-opcua.git submodules/automation/protocols/freeopcua 2>/dev/null || echo "  [跳过] freeopcua 已存在"
git submodule add https://github.com/libplctag/libplctag.git submodules/automation/protocols/libplctag 2>/dev/null || echo "  [跳过] libplctag 已存在"
git submodule add https://github.com/zhaopeiym/IoTClient.git submodules/automation/protocols/iotclient 2>/dev/null || echo "  [跳过] iotclient 已存在"
git submodule add https://github.com/gijzelaerr/python-snap7.git submodules/automation/protocols/python-snap7 2>/dev/null || echo "  [跳过] python-snap7 已存在"
git submodule add https://github.com/dmroeder/pylogix.git submodules/automation/protocols/pylogix 2>/dev/null || echo "  [跳过] pylogix 已存在"
git submodule add https://github.com/ottowayi/pycomm3.git submodules/automation/protocols/pycomm3 2>/dev/null || echo "  [跳过] pycomm3 已存在"
git submodule add https://github.com/gopcua/opcua.git submodules/automation/protocols/gopcua 2>/dev/null || echo "  [跳过] gopcua 已存在"

# IIoT平台
echo -e "\n${GREEN}>>> IIoT平台${NC}"
git submodule add https://github.com/thingsboard/thingsboard.git submodules/automation/iiot-platforms/thingsboard 2>/dev/null || echo "  [跳过] thingsboard 已存在"
git submodule add https://github.com/apache/streampipes.git submodules/automation/iiot-platforms/streampipes 2>/dev/null || echo "  [跳过] streampipes 已存在"
git submodule add https://github.com/sitewhere/sitewhere.git submodules/automation/iiot-platforms/sitewhere 2>/dev/null || echo "  [跳过] sitewhere 已存在"
git submodule add https://github.com/jetlinks/jetlinks-community.git submodules/automation/iiot-platforms/jetlinks 2>/dev/null || echo "  [跳过] jetlinks 已存在"
git submodule add https://github.com/pnoker/iot-dc3.git submodules/automation/iiot-platforms/iot-dc3 2>/dev/null || echo "  [跳过] iot-dc3 已存在"
git submodule add https://github.com/dgiot/dgiot.git submodules/automation/iiot-platforms/dgiot 2>/dev/null || echo "  [跳过] dgiot 已存在"

# 边缘计算
echo -e "\n${GREEN}>>> 边缘计算${NC}"
git submodule add https://github.com/Edgenesis/shifu.git submodules/automation/edge/shifu 2>/dev/null || echo "  [跳过] shifu 已存在"
git submodule add https://github.com/emqx/neuron.git submodules/automation/edge/neuron 2>/dev/null || echo "  [跳过] neuron 已存在"
git submodule add https://github.com/thingsboard/thingsboard-gateway.git submodules/automation/edge/thingsboard-gateway 2>/dev/null || echo "  [跳过] thingsboard-gateway 已存在"

# ==============================================================================
# 板块二：工业设计与制造（Industrial Design & Manufacturing）
# ==============================================================================
echo -e "\n${YELLOW}[3/3] 添加工业设计与制造板块子模块...${NC}"

# CAD图形平台
echo -e "\n${GREEN}>>> CAD图形平台${NC}"
git submodule add https://github.com/FreeCAD/FreeCAD.git submodules/design-manufacturing/cad/freecad 2>/dev/null || echo "  [跳过] freecad 已存在"
git submodule add https://github.com/openscad/openscad.git submodules/design-manufacturing/cad/openscad 2>/dev/null || echo "  [跳过] openscad 已存在"
git submodule add https://github.com/qcad/qcad.git submodules/design-manufacturing/cad/qcad 2>/dev/null || echo "  [跳过] qcad 已存在"
git submodule add https://github.com/LibreCAD/LibreCAD.git submodules/design-manufacturing/cad/librecad 2>/dev/null || echo "  [跳过] librecad 已存在"
git submodule add https://github.com/mikowiec/rhioCAD.git submodules/design-manufacturing/cad/narocad 2>/dev/null || echo "  [跳过] narocad 已存在"
git submodule add https://github.com/kovacsv/visualscriptcad.git submodules/design-manufacturing/cad/visualscriptcad 2>/dev/null || echo "  [跳过] visualscriptcad 已存在"
git submodule add https://github.com/GilesBathgate/RapCAD.git submodules/design-manufacturing/cad/rapcad 2>/dev/null || echo "  [跳过] rapcad 已存在"
git submodule add https://github.com/BRL-CAD/brlcad.git submodules/design-manufacturing/cad/brlcad 2>/dev/null || echo "  [跳过] brlcad 已存在"
git submodule add https://github.com/inr-kit/McCAD-Library.git submodules/design-manufacturing/cad/mccad 2>/dev/null || echo "  [跳过] mccad 已存在"
git submodule add https://github.com/xibyte/jsketcher.git submodules/design-manufacturing/cad/jsketcher 2>/dev/null || echo "  [跳过] jsketcher 已存在"
git submodule add https://github.com/qunat/Pythonocc-CAD.git submodules/design-manufacturing/cad/brepcad 2>/dev/null || echo "  [跳过] brepcad 已存在"
git submodule add https://github.com/Macaad3d/Macad3D.git submodules/design-manufacturing/cad/macad3d 2>/dev/null || echo "  [跳过] macad3d 已存在"

# CAE仿真
echo -e "\n${GREEN}>>> CAE仿真${NC}"
git submodule add https://github.com/OpenFOAM/OpenFOAM-dev.git submodules/design-manufacturing/cae/openfoam 2>/dev/null || echo "  [跳过] openfoam 已存在"
git submodule add https://github.com/DISOGitHub/FastCAE.git submodules/design-manufacturing/cae/fastcae 2>/dev/null || echo "  [跳过] fastcae 已存在"

# EDA电子设计
echo -e "\n${GREEN}>>> EDA电子设计${NC}"
git submodule add https://github.com/LibrePCB/LibrePCB.git submodules/design-manufacturing/eda/librepcb 2>/dev/null || echo "  [跳过] librepcb 已存在"

# 几何造型器
echo -e "\n${GREEN}>>> 几何造型器${NC}"
git submodule add https://github.com/mcneel/opennurbs.git submodules/design-manufacturing/geometry-kernel/opennurbs 2>/dev/null || echo "  [跳过] opennurbs 已存在"
git submodule add https://github.com/BIMCoderLiang/LNLib.git submodules/design-manufacturing/geometry-kernel/lnlib 2>/dev/null || echo "  [跳过] lnlib 已存在"

# 显示渲染器
echo -e "\n${GREEN}>>> 显示渲染器${NC}"
git submodule add https://github.com/openscenegraph/OpenSceneGraph.git submodules/design-manufacturing/renderer/openscenegraph 2>/dev/null || echo "  [跳过] openscenegraph 已存在"
git submodule add https://github.com/Kitware/VTK.git submodules/design-manufacturing/renderer/vtk 2>/dev/null || echo "  [跳过] vtk 已存在"
git submodule add https://github.com/fougue/mayo.git submodules/design-manufacturing/renderer/mayo 2>/dev/null || echo "  [跳过] mayo 已存在"

# 几何约束求解器
echo -e "\n${GREEN}>>> 几何约束求解器${NC}"
git submodule add https://github.com/solvespace/solvespace.git submodules/design-manufacturing/constraint-solver/solvespace 2>/dev/null || echo "  [跳过] solvespace 已存在"
git submodule add https://github.com/CadQuery/PlaneGCS.git submodules/design-manufacturing/constraint-solver/planegcs 2>/dev/null || echo "  [跳过] planegcs 已存在"
git submodule add https://github.com/peizhan/psketcher.git submodules/design-manufacturing/constraint-solver/psketcher 2>/dev/null || echo "  [跳过] psketcher 已存在"
git submodule add https://github.com/ericPrince/constraint-solver.git submodules/design-manufacturing/constraint-solver/eric-constraint-solver 2>/dev/null || echo "  [跳过] eric-constraint-solver 已存在"
git submodule add https://github.com/seominjoon/geosolver.git submodules/design-manufacturing/constraint-solver/geosolver 2>/dev/null || echo "  [跳过] geosolver 已存在"
git submodule add https://github.com/Geoplexity/Frontier.git submodules/design-manufacturing/constraint-solver/frontier 2>/dev/null || echo "  [跳过] frontier 已存在"

# UI界面框架
echo -e "\n${GREEN}>>> UI界面框架${NC}"
git submodule add https://github.com/czyt1988/SARibbon.git submodules/design-manufacturing/ui-framework/saribbon 2>/dev/null || echo "  [跳过] saribbon 已存在"
git submodule add https://github.com/liang1057/QtRibbonGUI.git submodules/design-manufacturing/ui-framework/qtribbon 2>/dev/null || echo "  [跳过] qtribbon 已存在"

# 空间数据索引
echo -e "\n${GREEN}>>> 空间数据索引${NC}"
git submodule add https://github.com/libspatialindex/libspatialindex.git submodules/design-manufacturing/spatial-index/libspatialindex 2>/dev/null || echo "  [跳过] libspatialindex 已存在"

# 数据格式
echo -e "\n${GREEN}>>> 数据格式${NC}"
git submodule add https://github.com/ifcquery/ifcplusplus.git submodules/design-manufacturing/data-format/ifcpp 2>/dev/null || echo "  [跳过] ifcpp 已存在"

# 计算几何
echo -e "\n${GREEN}>>> 计算几何${NC}"
git submodule add https://github.com/CGAL/cgal.git submodules/design-manufacturing/computational-geometry/cgal 2>/dev/null || echo "  [跳过] cgal 已存在"

# ==============================================================================
# 完成
# ==============================================================================
echo -e "\n${GREEN}================================================${NC}"
echo -e "${GREEN}   ✅ 子模块添加完成！${NC}"
echo -e "${GREEN}================================================${NC}"
echo -e "\n统计信息："
echo -e "  工业自动化板块: $(ls -d submodules/automation/*/ 2>/dev/null | wc -l) 个分类"
echo -e "  工业设计制造板块: $(ls -d submodules/design-manufacturing/*/ 2>/dev/null | wc -l) 个分类"
echo -e "  子模块总数: $(git submodule status 2>/dev/null | wc -l) 个"
echo -e "\n下一步："
echo -e "  git add ."
echo -e "  git commit -m 'Add all submodules'"
echo -e "  git push origin main"
