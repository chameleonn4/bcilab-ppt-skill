# bcilab-ppt-skill

给 Codex 等 AI 编程助手使用的演示文稿技能。可以新建演示文稿、按参考素材复刻版式，也可以将现有 PPTX 转成 PPTD 后修改。默认交付可编辑的完整 PPTD 项目目录和导出的 `.pptx`。导出默认加淡入淡出的页面切换。

## 用 Codex 一句话安装

在本机的 Codex 会话里粘贴下面这句话。安装需要 Node.js 18+、npm 和 Python 3。首次下载仓库和安装依赖需要网络。

> 请把 https://github.com/chameleonn4/bcilab-ppt-skill/tree/main/skills/open-kimi-ppt 安装为本机 Codex 的用户级技能。如果已安装，就检查现有版本并保留文件。安装后在技能目录执行 `npm ci --ignore-scripts --no-audit --no-fund`，用 `tests/fixtures/minimal/minimal.pptd` 导出一份测试 PPTX 到临时目录，并告诉我安装路径和验证结果。

安装完成后，新开一个 Codex 会话，输入 `$open-kimi-ppt` 来选用技能。例如：

> 用 `$open-kimi-ppt` 做一份 6 页的项目进展汇报，涵盖目标、方法、进展、结果、风险和下一步。请交付完整 PPTD 项目和 `.pptx`。

其他支持 `SKILL.md` 的 AI 助手可以把 `skills/open-kimi-ppt` 整个目录放入该助手的技能目录，并在复制后的目录中运行同一条 `npm ci` 命令。

## 手动安装到 Codex

下面是 Windows PowerShell 示例。`CODEX_HOME` 未设置时，使用 `~/.codex`。`git clone` 会在当前目录创建检出目录。若目标技能目录已存在，请检查其中的版本和本地改动。

```powershell
git clone https://github.com/chameleonn4/bcilab-ppt-skill.git
$codexDir = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $env:USERPROFILE '.codex' }
$skillsDir = Join-Path $codexDir 'skills'
$skillDir = Join-Path $skillsDir 'open-kimi-ppt'
if (Test-Path -LiteralPath $skillDir) { throw "Skill already exists at $skillDir" }
New-Item -ItemType Directory -Path $skillsDir -Force | Out-Null
Copy-Item -LiteralPath '.\bcilab-ppt-skill\skills\open-kimi-ppt' -Destination $skillDir -Recurse
npm --prefix "$skillDir" ci --ignore-scripts --no-audit --no-fund
```

## 手动导出和编辑

在上面安装后，可以用 PowerShell 将示例导出到系统临时目录。实际使用时，把示例的 `.pptd` 路径换成自己的项目清单。

```powershell
python "$skillDir\scripts\export_pptx.py" `
  "$skillDir\tests\fixtures\minimal\minimal.pptd" `
  --output (Join-Path $env:TEMP 'open-kimi-ppt-smoke.pptx')
```

默认导出使用随技能发布的本地 WASM。需要字体嵌入时可尝试加 `--browser`，导出后检查字体是否实际嵌入。浏览器导出和图片检查需要 Chrome、Edge 等 Chromium 浏览器。演示稿引用的远程图片或字体仍需网络。

要手动编辑 PPTD，可启动本地编辑器。然后在 Chrome 或 Edge 中打开 `http://127.0.0.1:55173/`，选择包含清单、页面和素材的整个 PPTD 项目目录。

```powershell
node "$skillDir\bin\open-kimi-ppt-skill.js" serve
```

## 内容与来源

- [SKILL.md](skills/open-kimi-ppt/SKILL.md) 定义 AI 制作、修改和导出演示文稿的工作流。
- [PPTD 格式指南](skills/open-kimi-ppt/reference/pptd.md) 介绍清单、页面和元素语法。
- [示例项目](skills/open-kimi-ppt/tests/fixtures/minimal/) 可用于检查本地导出是否正常。

本仓库发布经授权的本机技能副本，保留 Binaryify 项目信息及 Kimi 组件的来源说明。相关组件的权利归各自权利人所有。
