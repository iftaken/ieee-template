# IEEEtran LaTeX Template

[![GitHub release](https://img.shields.io/github/release/iftaken/ieee-template/all.svg)](https://github.com/iftaken/ieee-template/releases)
[![Compile](https://github.com/iftaken/ieee-template/actions/workflows/compile.yml/badge.svg)](https://github.com/iftaken/ieee-template/actions/workflows/compile.yml)

基于 IEEE 官方 `IEEEtran.cls` 的通用 IEEE 期刊 LaTeX 模板，适用于 IEEE 旗下各类期刊和会议投稿。

## 关于 IEEEtran

`IEEEtran.cls` 是 IEEE 官方维护的 LaTeX 文档类，广泛用于 IEEE Transactions、Journals、Magazines 和 Conference 论文的排版。该文档类由 Tectonic 自动从 CTAN 获取，无需随仓库分发。

本模板提供了开箱即用的项目结构，包括示例论文、参考文献数据库、编译脚本和 GitHub Actions CI/CD。

## 支持的期刊/会议

通过修改 `\documentclass` 选项和 `\markboth` 页眉信息，可适配：

- IEEE Transactions on Signal Processing
- IEEE Transactions on Communications
- IEEE Transactions on Information Theory
- IEEE Transactions on Wireless Communications
- IEEE Journal on Selected Areas in Communications
- IEEE Communications Magazine
- IEEE International Conference on Communications (ICC)
- IEEE Global Communications Conference (GLOBECOM)
- 以及其他 IEEE 期刊和会议

## 快速开始

### 在线编译（推荐）

点击 [Use this template](https://github.com/iftaken/ieee-template/generate) 创建自己的论文仓库，GitHub Actions 会自动编译并在 Releases 中发布 PDF。

### 本地编译

#### 使用 Tectonic

```bash
tectonic -X compile main.tex
```

#### 使用 latexmk

```bash
latexmk -pdf main.tex
```

#### 使用 Make

```bash
make          # 编译生成 main.pdf
make clean    # 清理中间文件
```

### Docker 编译

```bash
docker run --rm --platform linux/amd64 \
  -v $(pwd):/app \
  -v ~/.cache/paper-tectonic:/root/.cache/Tectonic \
  crpi-b75iph3qtzyryyvz.cn-hangzhou.personal.cr.aliyuncs.com/paper-prod/paper-sandbox-cli:latest \
  tectonic -X compile main.tex
```

## 文件结构

```
.
├── main.tex              # 论文主文件
├── main.pdf              # 编译输出
├── references.bib        # 参考文献数据库
├── Makefile              # 编译快捷命令
├── latexmkrc             # latexmk 配置
├── init.sh               # 初始化脚本
├── .gitignore            # 排除编译产物
└── AGENTS.md             # Agent 配置
```

## IEEEtran 文档类

本模板使用 IEEE 官方 `IEEEtran.cls`，该文档类由 Tectonic 自动从 CTAN 获取。

### 文档类选项

| 选项 | 说明 |
|------|------|
| `journal` | 期刊模式（双栏，IEEE 期刊格式）—— 默认 |
| `conference` | 会议模式（会议论文格式） |
| `peerreview` | 审稿模式（双倍行距，留白更大） |
| `draft` | 草稿模式（显示排版问题标记） |

在 `main.tex` 中切换：

```latex
\documentclass[journal]{IEEEtran}
%          ^^^^^^^ 切换此选项
```

### IEEEtran 特有命令

| 命令 | 说明 |
|------|------|
| `\IEEEmembership{...}` | IEEE 会员等级标注 |
| `\thanks{...}` | 作者脚注（机构、资助信息） |
| `\markboth{left}{right}` | 页眉信息 |
| `\IEEEkeywords` | 关键词环境 |
| `\appendices` | 附录起始标记 |
| `\IEEEPARstart` | IEEE 风格段落首字下沉 |

### 定理环境

```latex
\newtheorem{theorem}{Theorem}
\newtheorem{lemma}{Lemma}
\newtheorem{definition}{Definition}
\newtheorem{corollary}{Corollary}
\newtheorem{proposition}{Proposition}
```

## 参考文献样式

使用 `\bibliographystyle{IEEEtran}` 获得 IEEE 编号引用格式 `[1]`, `[2]`, ...。

使用 Tectonic 时，一条命令即可自动完成所有编译轮次（包括 BibTeX）。

## 示例内容

模板包含一篇关于「深度学习的 Massive MIMO 信道估计」的示例论文，涉及：

- 大规模 MIMO 系统
- 深度学习与卷积神经网络
- 信道估计与导频设计
- 3GPP 空间信道模型
- 压缩感知
- 理论收敛性分析
- 计算复杂度分析

## 适配到其他 IEEE 期刊

1. 修改 `main.tex` 中的 `\markboth` 页眉为对应期刊名称
2. 调整示例内容以符合目标期刊的范围
3. 如有特殊格式要求（如某些 IEEE Transactions 的子类），参考 IEEE Author Digital Toolbox

## 许可

本仓库中的 `IEEEtran.cls` 遵循 LaTeX Project Public License (LPPL)。其余文件采用 MIT License。
