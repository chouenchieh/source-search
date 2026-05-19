# source-search — 来源搜索与核实技能

Claude Code 技能：搜索官方一手来源的政策/法规/文件链接，并通过 **CDP 浏览器逐条打开确认** 后方可输出。

## 为什么需要这个技能

搜索引擎的 snippet 可能过时、张冠李戴、或被 SEO 污染。不管一个链接看起来多像是正确的——只要没有在浏览器里真正打开看过页面内容，就不能放进结果。

这个技能强制执行一条不可协商的规则：**没有打开核实过的链接，不得作为结果输出。**

## 依赖

- [web-access](https://github.com/eze-is/web-access) — 提供 CDP Proxy 浏览器核实能力
- Claude Code（支持 skill 和子 Agent 分治）

## 安装

```bash
# 克隆到 Claude Code skills 目录
mkdir -p ~/.claude/skills
git clone https://github.com/chouenchieh/source-search.git ~/.claude/skills/source-search

# 如果你的 agent 配置目录不同，创建 symlink
mkdir -p ~/.agents/skills
ln -s ~/.claude/skills/source-search ~/.agents/skills/source-search
```

## 使用

```
/source-search 韩国机器人产业政策 .go.kr
/source-search EU AI Act 实施进展 .europa.eu
/source-search 中国具身智能产业政策 .gov.cn
```

### 参数

- `[调研主题]` — 要搜索的政策/法规/文件主题，支持中英双语
- `[目标域名限制]` — 可选，限定只收集特定域名的来源（如 `.gov.cn`、`.europa.eu`、`.go.kr`）

## 工作流

```
明确搜索目标 → 搜索定位 → CDP 逐条核实 → 只输出核实通过的
```

1. **明确搜索目标** — 提取主题关键词、目标域名、时间范围
2. **搜索定位** — WebSearch + 当地语言关键词搜索候选链接
3. **CDP 逐条核实** — 每个链接必须在浏览器中打开，确认：
   - 页面能打开（非 404/空白）
   - 内容确实匹配声称的主题
   - 确实为官方一手发布
4. **输出** — 只输出核实通过的链接，附核实摘要

### 批量核实

超过 8 个链接时，自动分治给子 Agent 并行核实，主 Agent 只做搜索和汇总。

## 输出格式

```markdown
## 来源核实报告

核实时间：2026-05-19
核实方式：CDP 浏览器逐条打开确认

| # | 政策/文件名称 | 官方链接（已打开确认） | 核实摘要 |
|---|-------------|---------------------|---------|

以下链接经核实存在问题，已替换为正确链接：
| 原链接 | 问题 | 替换为 |

以下政策未找到有效的官方在线原文：
| 名称 | 搜索范围 | 替代来源（如有） |
```

## 适用场景

- 跨国政策调研
- 法规汇编链接核实
- 学术引用来源确认
- 任何需要"确认链接在当下有效"的来源收集

## 本技能不做的事

- 不对政策内容做实质性法律分析
- 不翻译政策内容（除非用户要求）
- 不保证链接永久有效——只保证核实时刻有效

## License

MIT
