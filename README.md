# Makise Kurisu Codex Pet

A high-resolution chibi Makise Kurisu desktop pet for the Codex desktop app.

![Idle animation](preview/idle.gif)
![Jumping animation](preview/jumping.gif)

## Features

- Codex pet format v2
- 8 columns x 11 rows, 192 x 208 pixels per frame
- 73 animation and look-direction frames
- Idle, running, waving, jumping, failed, waiting, working, and review states
- 16-direction pointer tracking
- Transparent lossless WebP spritesheet
- Tested in the macOS Codex desktop client

## Install on macOS

Clone the repository and run:

```bash
./install.sh
```

The installer copies the package to:

```text
~/.codex/pets/kurisu-makise-v4
```

If an older copy is present, it is preserved under `~/.codex/pets-backups/`.
Restart Codex after installation, then select **牧濑红莉栖** in the desktop pet/avatar settings if it is not already selected.

## Manual installation

```bash
mkdir -p ~/.codex/pets/kurisu-makise-v4
cp -R pet/kurisu-makise-v4/. ~/.codex/pets/kurisu-makise-v4/
```

Restart Codex after copying the files.

## Atlas overview

![Complete 8 x 11 atlas overview](preview/contact-sheet.png)

## Project scope

This public release intentionally contains only the finished pet package, two lightweight animation previews, the atlas overview, and the installer. Iteration drafts, source references, rejected generations, prompts, and internal QA material are not included.

## Fan-work and licensing notice

Makise Kurisu and *STEINS;GATE* belong to their respective rights holders. This repository is an unofficial, non-commercial fan project and is not affiliated with or endorsed by the rights holders or OpenAI.

The character artwork is AI-assisted fan artwork developed through human-directed iteration. It is not copied from an official game or anime spritesheet. See [ASSET-NOTICE.md](ASSET-NOTICE.md) before redistributing the artwork.

The installer script is available under the terms in [LICENSE-CODE](LICENSE-CODE).

## 中文说明

这是一个非官方、非商业的牧濑红莉栖 Codex Q版桌宠。执行 `./install.sh` 后重启 Codex，即可在桌宠/头像设置中选择“牧濑红莉栖”。本仓库不包含制作过程中的参考图、废稿、提示词和内部验收材料。
