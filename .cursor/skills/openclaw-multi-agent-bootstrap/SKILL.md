---
name: openclaw-multi-agent-bootstrap
description: 使用 multi-agent-template 一键生成 OpenClaw 多 Agent 团队（协调员 + 多专家工作区、openclaw.json、飞书账户与绑定）。在用户需要搭建 OpenClaw 多 Agent、配置飞书多机器人、从模板生成协调员与专家工作区、或编辑 team-config/bootstrap 时使用本技能。
---

# OpenClaw 多 Agent 团队一键生成

基于 `bootstrap-multi-agent.sh` 与 `team-config.sh`，从当前模板生成完整 OpenClaw 多 Agent 配置与工作区目录。

## 何时使用

- 用户要搭建 **OpenClaw 多 Agent 团队**、**飞书多机器人**、**协调员 + 专家工作区**
- 用户询问 **team-config.sh**、**bootstrap-multi-agent.sh** 用法或如何增删专家
- 用户需要 **一键生成** openclaw.json、workspace、workspace-{id}、agents/Agent.md

## 项目功能概览

| 组件 | 作用 |
|------|------|
| `team-config.sh` | 唯一配置源：协调员、服务对象、模型 API、飞书账户、专家列表、工作区路径、模板目录 |
| `bootstrap-multi-agent.sh` | 读取配置 → 生成 openclaw.json、workspace/、各 workspace-{id}/、agents/Agent.md；保留已有 gateway token |
| `workspace/` | 协调员工作区（IDENTITY、USER、SOUL、AGENTS、TOOLS、BOOTSTRAP、HEARTBEAT、SKILL.md） |
| `workspace-{id}/` | 各专家工作区 + 对应 skill 子目录（如 android-framework-expert） |
| `agents/Agent.md` | 团队管理文档（协调员 + 各专家职责与工作流） |

## 使用步骤

1. **确定目标目录**（如 `.openclaw` 或项目下的某目录）。
2. **准备配置**  
   - 将 `team-config.sh` 复制到目标目录，或在该目录已有 `team-config.sh` 时直接编辑。  
   - 若从其他目录执行脚本：`TEMPLATE_DIR` 指向本模板根目录（如 `../multi-agent-template`）。
3. **编辑 team-config.sh**（见下「配置项说明」）。
4. **执行生成**  
   - 在目标目录：`bash bootstrap-multi-agent.sh`  
   - 或：`bash /path/to/multi-agent-template/bootstrap-multi-agent.sh`（会优先读取目标目录下的 `team-config.sh`）。  
   - 可选：`bash bootstrap-multi-agent.sh /path/to/target` 传入目标目录。
5. **检查**  
   - 确认 `WORKSPACE_BASE` 与部署环境一致；查看生成的 `openclaw.json`、`workspace/`、`workspace-{id}/`、`agents/Agent.md`。

## 配置项说明（team-config.sh）

- **协调员**：`COORDINATOR_ID`、`COORDINATOR_NAME`、`COORDINATOR_EMOJI`
- **服务对象**：`OWNER_NAME`、`OWNER_TITLE`、`OWNER_TIMEZONE`、`OWNER_NOTES`、`OWNER_PROJECT`
- **模型**：`MODEL_DEFAULT`；智谱 `ZHIPU_*`；SiliconFlow `SILICONFLOW_*`
- **飞书账户**：`FEISHU_ACCOUNTS`，格式 `id:name:appId:appSecret:description`，多个用 `|` 分隔
- **专家列表**：`EXPERTS`，格式 `id:name:emoji:skillDir:description:specialties`，多个用 `|` 分隔  
  - 例如：`pm:项目经理:📅:project-manager-expert:项目经理:项目计划、进度、风险`
- **工作区路径**：`WORKSPACE_BASE`，`.` 表示配置所在目录
- **模板目录**：`TEMPLATE_DIR`，留空则用脚本所在目录；脚本复制到别处运行时填 `../multi-agent-template` 等

## 增删专家

1. **在 team-config.sh 中**  
   - 在 `EXPERTS` 中增删一行（保持 `id:name:emoji:skillDir:description:specialties`）。  
   - 在 `FEISHU_ACCOUNTS` 中为每个 Agent 配飞书账户（id 与 EXPERTS 的 id 一致）。
2. **模板中新增专家**  
   - 在模板中新增 `workspace-{id}/`，包含 IDENTITY、USER、SOUL、AGENTS、TOOLS、BOOTSTRAP、HEARTBEAT 及对应 `{skillDir}/SKILL.md`。  
   - 再在 `EXPERTS` 中增加该 id 及 skillDir，重新运行 bootstrap。
3. **重新运行** `bootstrap-multi-agent.sh` 会覆盖已生成的工作区文件；已有 `openclaw.json` 时 **gateway token 会保留**。

## 模板替换规则

脚本会把模板中的占位符替换为配置值：

- `三三` → `COORDINATOR_NAME`
- `三哥` → `OWNER_TITLE`
- `张三` → `OWNER_NAME`
- 若模板中写有占位符「专家名称列表」，会替换为当前 `EXPERTS` 中的 name 列表（逗号分隔）

新增专家时，若希望协调员文档中出现其名字，需在模板（如 workspace/AGENTS.md、USER.md）中预留占位或事后手动维护。

## 生成物一览

- `openclaw.json`：models、agents.list、channels.feishu、bindings、tools.agentToAgent、gateway（含 token）、plugins 等
- `workspace/`：协调员 7+1 个 md + memory/、skills/
- `workspace-{id}/`：每个专家 7 个 md + memory/ + `{skillDir}/`
- `agents/Agent.md`：团队介绍、成员、工作流程、文件与配置位置说明

## 注意事项

- 路径在 openclaw.json 中会做反斜杠转义（Windows 友好）。
- 敏感信息（API Key、App Secret）仅存在于 `team-config.sh` 与生成的 `openclaw.json` 中，勿提交到版本库。
- 本模板默认面向「协调员 + 多专家」的 Android 专业团队；可保留结构、替换协调员/专家名称与 SKILL 内容以适配其他领域。
