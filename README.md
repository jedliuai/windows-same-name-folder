> **Chatgpt代充：[aishopvip.com](https://aishopvip.com)**

# Windows Same-Name Folder

Create an empty folder with the same name as a selected file directly from the Windows right-click menu.

一个很小的 Windows 右键菜单工具：右击文件，一键创建“同名空文件夹”。

## What It Solves

When organizing downloads, invoices, certificates, images, source files, or delivery documents, you often need this repetitive action:

```text
report.pdf -> report\
invoice-2026.xlsx -> invoice-2026\
photo_001.jpg -> photo_001\
```

Windows Explorer does not provide this action by default. This project adds it as a lightweight context-menu command.

## Why Use It

- **One right-click action**: no manual copy, paste, rename, or extension cleanup.
- **Uses the file name without extension**: `demo.txt` creates `demo`.
- **No admin required**: installs for the current Windows user only.
- **No background service**: just a small PowerShell script called by Explorer.
- **Easy to remove**: includes an uninstall script.
- **Windows 11 friendly**: includes optional scripts to enable or restore the classic right-click menu.

## Quick Start

1. Download the latest release ZIP from [Releases](https://github.com/jedliuai/windows-same-name-folder/releases).
2. Extract it to a stable folder, for example:

   ```text
   D:\Tools\windows-same-name-folder
   ```

3. Right-click `Install-CreateSameNameFolderContextMenu.ps1` and choose **Run with PowerShell**.
4. Right-click any file in Explorer and choose **Create same-name empty folder**.

Example:

```text
Before:  C:\Docs\contract.pdf
Action:  Right-click contract.pdf -> Create same-name empty folder
After:   C:\Docs\contract\
```

## Windows 11: Show The Classic Right-Click Menu

On Windows 11, the command may appear under **Show more options**. If you want the old full right-click menu directly:

- Run `Enable-Win11ClassicContextMenu.ps1`
- Explorer will restart automatically

To restore the Windows 11 modern right-click menu later:

- Run `Restore-Win11ModernContextMenu.ps1`
- Explorer will restart automatically

## Install Manually

If script execution is blocked, open PowerShell in this project folder and run:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Install-CreateSameNameFolderContextMenu.ps1
```

## Uninstall

Run:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Uninstall-CreateSameNameFolderContextMenu.ps1
```

This removes only the context-menu registration for the current user. It does not delete your files or folders.

## Behavior And Limits

- Works on files, not folders.
- Creates the new folder in the same directory as the selected file.
- Uses the selected file's base name without extension.
- If the target folder already exists, it shows a warning and does not overwrite anything.
- The installer writes to `HKEY_CURRENT_USER`, so it does not need administrator rights.
- Keep the extracted project folder in place after installing. The right-click command points to `Create-SameNameFolder.ps1`.

## 中文说明

这个工具适合经常整理文件的人，尤其是下面这些场景：

- 下载文件后，为每个文件创建一个同名资料夹
- 整理发票、合同、证书、图片、报价单、客户资料
- 把 `文件名.pdf` 快速整理成 `文件名\`
- 想要一个简单、可卸载、不常驻后台的小工具

安装后，右击任意文件，选择 **Create same-name empty folder**，即可在同目录创建同名空文件夹。

常见搜索叫法：

- Windows create folder from file name
- Windows same name folder context menu
- Explorer right-click create folder same name
- Windows 右键 创建同名文件夹
- 文件同名文件夹
- 右键同名空文件夹

## Project Positioning

This repository is part of a practical automation toolkit by [Jed Liu](https://github.com/jedliuai): small, transparent tools that remove repetitive desktop and business-document workflows.

## License

MIT License. See [LICENSE](LICENSE).

---

<!-- jedliuai-footer -->
由 [Jed杰德](https://jedliuai.com/) 维护 · 用 AI 重构工作、生活与创作。<br />
更多我用 AI 做的工具和教程：[jedliuai.com](https://jedliuai.com/)
