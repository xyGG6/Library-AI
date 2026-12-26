# Library-AI 治理入口

Development 统一维护通用组织规范。本发布仓库只提供接入指引，不包含内部治理资料或用户级配置。

## 启动

1. 核对工作目录、Git 根、分支、工作树与任务授权，阅读[项目指令](AGENTS.md)。在完整检出的子目录中可用 `git rev-parse --show-toplevel` 定位项目入口。
2. 以任务明确提供的 Development 只读资料根为起点，依次读取 `organization/README.md`、目标任务及相关批准决策、`organization/agents/bootstrap.md` 和 `organization/workflows/minimal.md`。项目约定在已批准的组织决策范围内细化执行，冲突时暂停相关判断。
3. 报告任务角色、授权边界、已读文件及来源提交号或版本。资料不可读时明确报告“Development 治理核验 NOT VERIFIED”，说明缺失路径、影响和恢复条件。仅继续已有充分依据和授权的独立工作，恢复访问后重新核验。

隔离会话或不自动发现项目指令的工具可使用以下启动提示，先填入已授权的可读位置。

> 请读取项目资料根下的 GOVERNANCE.md 和 AGENTS.md，按入口从指定的 Development 资料根读取组织规范。执行前报告实际读取的版本、授权和缺口。项目资料根为 ____，Development 资料根为 ____。

## 接入实验范围

根据项目负责人反馈，内部 Codex 工作区的以下四项实验通过。结论仅适用于当次环境，本发布副本未单独复验。

- 从 Development 下的普通项目目录启动
- 自动注入用户级与项目级提示
- 接入组织治理入口
- 跨会话交接与现场复核

项目内部更深层子目录启动、隔离环境启动与恢复、跨产品兼容性均为 NOT VERIFIED。
