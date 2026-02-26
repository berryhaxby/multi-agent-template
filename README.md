# multi-agent-template

OpenClaw 多 Agent 团队一键生成，纯 Shell 实现，无额外依赖。面向智能硬件/手机/POS 研发（IPD 流程），提供协调员 + 多领域专家工作区模板。

## 项目目录结构

本仓库为**模板仓库**，仅包含脚本与工作区模板；`openclaw.json` 与 `agents/Agent.md` 由脚本在**目标目录**中生成。

```
multi-agent-template/
├── bootstrap-multi-agent.sh   # 一键生成脚本
├── team-config.sh            # 团队配置（协调员、OWNER、API、飞书、专家列表、TEMPLATE_DIR）
├── workspace/                 # 协调员工作区模板
├── workspace-<id>/            # 各专家工作区模板（见下表）
├── README.md
└── .cursor/
    └── skills/
        └── openclaw-multi-agent-bootstrap/
            └── SKILL.md      # Cursor 技能：如何用本模板搭建团队
```

**生成后**，目标目录将包含：`openclaw.json`、`workspace/`、各 `workspace-<id>/`、`agents/Agent.md`。

## 当前预设：智能硬件研发团队（IPD）

`team-config.sh` 当前为 **智能硬件研发团队** 配置，共 **17 名专家**（协调员 + 16 名）：

| 领域 | 专家 ID | 角色 | 技能目录 |
|------|---------|------|----------|
| 协调 | defaults | 协调员 | workspace/ |
| 管理 | pm | 项目经理 | project-manager-expert |
| 系统方案 | se | SE | se-expert |
| 产品 | chanpin | 产品咖 | product-requirement-expert |
| 硬件 | yingjian | 硬件咖 | hardware-expert |
| 结构 | jiegou | 结构咖 | mechanical-expert |
| 软件 | qudong | 驱动咖 | driver-expert |
| 软件 | xitong | 系统咖（含 Android Framework、HAL） | system-expert |
| 软件 | yingyong | 应用咖 | application-expert |
| 软件 | ota | OTA 咖 | ota-expert |
| 软件 | anquan | 安全咖（SecureBoot/TEE/Keybox/加密芯片） | security-expert |
| 软件 | rjse | 软件 SE | software-architect-expert |
| 软件 | spm | SPM | spm-expert |
| 软件 | rjcp | 软件产品咖 | software-product-expert |
| 工程 | scm | SCM（代码管理与 CI/CD） | scm-expert |
| 测试 | ceshi | 测试咖（含专项、集成与回归、可靠性、认证） | test-quality-expert |
| 质量 | zhiliang | 质量咖 | quality-expert |
| 供应链 | gongying | 供应链咖 | supply-chain-expert |

各专家 SKILL 定义见 `workspace-<id>/<skillDir>/SKILL.md`。

## 用法

1. **准备目标目录**（如 `.openclaw` 或 `SM13_Project_Team`）。
2. **配置**：将 `team-config.sh` 复制到目标目录并编辑：
   - 协调员、OWNER（服务对象）、模型 API（智谱/硅基）、飞书账户（每行一个 Agent 的 appId/appSecret）
   - 需增删专家时编辑 `EXPERTS` 与 `FEISHU_ACCOUNTS`（格式见文件内注释）
   - **从目标目录执行脚本时**：必须设置 `TEMPLATE_DIR` 指向本仓库根目录（如 `../multi-agent-template`）。
3. **执行生成**：
   - 推荐（无需配 TEMPLATE_DIR）：  
     `bash /path/to/multi-agent-template/bootstrap-multi-agent.sh /path/to/目标目录`
   - 或在目标目录内：  
     `bash bootstrap-multi-agent.sh`（前提：已在该目录配置好 `TEMPLATE_DIR`）。

生成完成后，可运行 `openclaw doctor --fix` 检查/修复配置（如 `allowFrom` 等）。

## 专家目录为空时如何修复

若生成后 **目标目录下的 `workspace-*` 只有 `memory/`，没有 IDENTITY/AGENTS/SKILL 等**，原因是模板目录未指向本仓库。

**修复：** 在目标目录的 `team-config.sh` 中设置 **TEMPLATE_DIR** 指向本仓库根目录（如 `TEMPLATE_DIR=../multi-agent-template`），保存后重新执行 `bootstrap-multi-agent.sh`。  
或改用推荐用法：从本仓库执行并传入目标目录，无需配置 TEMPLATE_DIR。

## 流程说明

研发团队按 **IPD 流程**：项目经理（计划/进度/风险） + SE（系统方案/架构/接口） + 产品与需求 → 硬件 → 结构/ID → 软件（驱动/系统/应用/OTA/安全/软件SE/SPM/软件产品） → SCM（代码与 CI/CD） → 测试（含专项与集成） → 质量（流程/评审/度量） → 供应链/量产，由协调员分配任务与跟踪进度。
