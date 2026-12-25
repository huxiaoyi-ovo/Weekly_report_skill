# Weekly Research Report Skill（科研周报自动化工作流）

一套面向理工科研究生的 Agent Skill，用于从本机真实科研记录（Git 提交、实验日志、测试报告、答辩材料、Zotero 文献库）自动盘点每周进展与论文阅读，按固定 XeLaTeX 模板生成**自然、精简、像真人写的、图文并茂**的 3–4 页《学习科研周总结报告》PDF。

核心入口文件为根目录的 **`SKILL.md`**，支持 Antigravity、Codex CLI、Claude Code 等遵循 Agent Skills 规范的编程与科研助手。

---

## 效果预览

以下预览图取自本仓库内置的两期完整实作范例（源码、插图与 PDF 均位于 [`examples/`](./examples/)）：

| 范例一：2026.12.11 首页（连杆载荷 + 实机诊断） | 范例二：2026.12.18 首页（仿真排查 + 足力分配） | 论文阅读页（原论文架构图裁剪 + 四段式精简点评） |
| :---: | :---: | :---: |
| ![20261211 首页预览](./assets/preview_20261211_p1.png) | ![20261218 首页预览](./assets/preview_20261218_p1.png) | ![论文阅读页预览](./assets/preview_20261218_paper.png) |

---

## 核心特性

- **给导师看，而不是 AI 工作日志**：不抄内部修改流水（改了第几版、删了几页）和内部备忘（如“待向老师确认”），不脑补未提及的细节（如线上/线下、未记录的会议议题），严守“仿真 vs 实机”“已完成 vs 计划中”边界。
- **真人周报详略，拒绝细节堆砌**：不甩代码文件名/函数名，不抄论文超参数和整张实验表，不强套四段汇报公式；每条进展 2–5 行、每项论文评述 2–4 行、下周计划 1–2 行，正文讲主线，细节留给配图。
- **宁缺毋滥的配图与逐页验收**：有现成结果图、对比图或 PPT 截图就配图，纯文字事项不硬凑；论文架构图 300 DPI 裁剪去图注；编译后逐页看版面，通常自然落在 3–4 页。
- **一键 XeLaTeX 编译与干净交付**：内置 `ctexart` 模板与辅助脚本，最终目录仅保留 `main.tex`、`figures/`、规范命名 PDF 与源码 zip。

---

## 快速安装

将本仓库克隆到你所用 Agent 的本地 `skills` 目录即可生效：

### Antigravity

```bash
mkdir -p ~/.gemini/config/skills
git clone https://github.com/huxiaoyi-ovo/Weekly_report_skill.git \
  ~/.gemini/config/skills/weekly-research-report
```

### Codex CLI

```bash
mkdir -p ~/.agents/skills
git clone https://github.com/huxiaoyi-ovo/Weekly_report_skill.git \
  ~/.agents/skills/weekly-research-report
```

### Claude Code

```bash
mkdir -p ~/.claude/skills
git clone https://github.com/huxiaoyi-ovo/Weekly_report_skill.git \
  ~/.claude/skills/weekly-research-report
```

### 个性化配置

安装后，复制配置模板为本地 `config.yaml`（已被 `.gitignore` 忽略），填入你的姓名、项目仓库、周报输出目录与 Zotero 路径：

```bash
cd ~/.gemini/config/skills/weekly-research-report   # 替换为你的安装目录
cp config.example.yaml config.yaml
```

之后直接对助手说“开始写这周的周报”或“对照上周写学习科研周总结报告”即可触发完整工作流。

---

## 环境依赖

- **XeLaTeX + 中文宏包**：TeX Live（需含 `ctex`、`xeCJK`、常用思源/中文字体）
- **PDF 与图像处理工具**：`poppler-utils`（`pdftotext`、`pdftoppm`、`pdfinfo`）、`zip`、Python 3 + `Pillow`（用于裁剪与拼图）
- **可选搭配**：推荐同级安装 [Humanizer-zh](https://github.com/op7418/Humanizer-zh) 用于进一步润色中文表达；未安装时可直接依赖本仓库内置的 [`references/style-guide.md`](./references/style-guide.md)。

---

## 仓库结构

```text
Weekly_report_skill/
├── SKILL.md                     # 核心技能定义与四阶段执行工作流（入口文件）
├── config.example.yaml          # 个人路径与作者信息配置模板
├── resources/
│   └── template.tex             # XeLaTeX 周报固定模板（ctexart + A4 + 页眉页脚）
├── references/
│   └── style-guide.md           # 工科周报文风、去 AI 味检查清单与配图规范
├── scripts/
│   └── build_report.sh          # XeLaTeX 双编、150 DPI 预览渲染与清理打包脚本
├── examples/
│   ├── 20261211/                # 完整范例 1（连杆载荷、实机诊断、论文路线 + 2 篇精读）
│   └── 20261218/                # 完整范例 2（MuJoCo 排查、全身力控、磁吸爬壁 + 2 篇精读）
├── assets/                      # README 展示用 PDF 渲染预览图
└── LICENSE                      # MIT License
```

### 辅助脚本用法

```bash
# 1. 编译两遍 XeLaTeX 并生成规范命名 PDF
./scripts/build_report.sh build   ./examples/20261218 2026.12.18 胡潇屹

# 2. 按 150 DPI 导出逐页 PNG 供排版视觉验收
./scripts/build_report.sh preview ./examples/20261218 2026.12.18 胡潇屹

# 3. 清理中间产物并打包 main.tex 与 figures/
./scripts/build_report.sh package ./examples/20261218 20261218
```

---

## License

[MIT](./LICENSE)
