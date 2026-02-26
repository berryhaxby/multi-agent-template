#!/bin/bash
# 多 Agent 研发团队配置（智能手机/POS 等智能硬件研发流程）
# 用法: 复制为 team-config.sh 到目标目录并编辑 API/飞书等，然后执行: bash bootstrap-multi-agent.sh

# ============ 协调员 ============
COORDINATOR_ID=defaults
COORDINATOR_NAME=小宝
COORDINATOR_EMOJI=🤝

# ============ 服务对象（项目负责人） ============
OWNER_NAME=魔都憨宝哥
OWNER_TITLE=宝哥
OWNER_TIMEZONE=Asia/Shanghai
OWNER_NOTES="研发项目领导；最终决策与审批由宝哥负责。高风险建议需宝哥审批，关键节点需及时上报。"
OWNER_PROJECT="领导智能硬件/手机/POS 研发项目，带领多领域研发团队"

# ============ 团队主题与项目名（用于 Agent.md 与协调员工作区，可选） ============
TEAM_THEME=智能硬件研发团队
TEAM_DESC="智能手机/POS 等智能硬件研发团队（IPD 流程），为${OWNER_TITLE}（${OWNER_NAME}）领导的研发项目提供项目管理、SE、产品、硬件、结构、软件（驱动/系统/应用/OTA/安全/软件SE/SPM/软件产品）、SCM（代码管理与CI/CD）、测试（含专项与集成）、质量与供应链支持。"
PROJECT_NAME=智能硬件研发项目

# ============ 模型 API ============
MODEL_DEFAULT=siliconflow/deepseek-ai/DeepSeek-V3.2
ZHIPU_APIKEY=your_zhipu_apikey
ZHIPU_BASE=https://open.bigmodel.cn/api/paas/v4
SILICONFLOW_APIKEY=your_siliconflow_apikey
SILICONFLOW_BASE=https://api.siliconflow.cn/v1

# ============ 飞书账户（id:name:appId:appSecret:description，用 | 分隔多个） ============
FEISHU_ACCOUNTS="defaults:小宝:App_ID:App_Secret:研发团队协调员|\
pm:项目经理:App_ID:App_Secret:项目经理|\
se:SE:App_ID:App_Secret:系统/方案工程师|\
chanpin:产品咖:App_ID:App_Secret:产品与需求专家|\
yingjian:硬件咖:App_ID:App_Secret:硬件设计专家|\
jiegou:结构咖:App_ID:App_Secret:结构与ID专家|\
qudong:驱动咖:App_ID:App_Secret:驱动开发专家|\
xitong:系统咖:App_ID:App_Secret:系统工程师|\
yingyong:应用咖:App_ID:App_Secret:应用开发专家|\
ota:OTA咖:App_ID:App_Secret:OTA专家|\
anquan:安全咖:App_ID:App_Secret:安全工程师（SecureBoot/TEE/Keybox/加密芯片）|\
rjse:软件SE:App_ID:App_Secret:软件架构师|\
spm:SPM:App_ID:App_Secret:软件项目管理|\
rjcp:软件产品咖:App_ID:App_Secret:软件产品|\
scm:SCM:App_ID:App_Secret:代码管理与CI/CD|\
ceshi:测试咖:App_ID:App_Secret:测试与质量专家|\
zhiliang:质量咖:App_ID:App_Secret:质量工程师（IPD流程与体系）|\
gongying:供应链咖:App_ID:App_Secret:供应链与采购专家"

# ============ 专家列表（id:name:emoji:skillDir:description:specialties，用 | 分隔多个） ============
EXPERTS="pm:项目经理:📅:project-manager-expert:项目经理:项目计划、进度、风险、资源、干系人|\
se:SE:⚙️:se-expert:系统/方案工程师:系统架构、方案、接口、技术选型|\
chanpin:产品咖:📋:product-requirement-expert:产品与需求专家:PRD、需求管理、排期、风险管理|\
yingjian:硬件咖:🔌:hardware-expert:硬件设计专家:原理图、PCB、射频、电源、硬件认证|\
jiegou:结构咖:📐:mechanical-expert:结构与ID专家:堆叠、结构、散热、ID、模具|\
qudong:驱动咖:🔧:driver-expert:驱动开发专家:内核驱动、设备树、HAL|\
xitong:系统咖:🖥️:system-expert:系统工程师:分区、启动、Android Framework、HAL、init、服务|\
yingyong:应用咖:📱:application-expert:应用开发专家:应用架构、业务逻辑、UI|\
ota:OTA咖:📤:ota-expert:OTA专家:差分包、回滚、版本发布|\
anquan:安全咖:🔐:security-expert:安全工程师:SecureBoot、TEE、Keybox、加密芯片|\
rjse:软件SE:🏗️:software-architect-expert:软件架构师:软件架构、接口、技术选型|\
spm:SPM:📊:spm-expert:软件项目管理:软件计划、进度、资源、交付|\
rjcp:软件产品咖:📝:software-product-expert:软件产品:软件需求、PRD、优先级|\
scm:SCM:🔀:scm-expert:代码管理与CI/CD:代码管理、分支策略、CI/CD环境与流水线|\
ceshi:测试咖:🧪:test-quality-expert:测试与质量专家:测试方案、专项（性能/NFC/网络）、集成与回归、可靠性、认证测试|\
zhiliang:质量咖:✅:quality-expert:质量工程师:IPD流程、评审门禁、度量、过程改进、FMEA|\
gongying:供应链咖:📦:supply-chain-expert:供应链与采购专家:物料、供应商、成本、量产"

# ============ 工作区路径（. 表示配置文件所在目录） ============
WORKSPACE_BASE=.

# ============ 模板目录（从目标目录执行 bootstrap 时必填，指向本模板根目录） ============
# 例：目标目录为 .openclaw 且与 multi-agent-template 同级则填 ../multi-agent-template
TEMPLATE_DIR=../multi-agent-template
