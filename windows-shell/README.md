# Windows Shell 进程查询工具

## 项目简介

**Windows Shell 进程查询工具** 是一套基于 Bash 脚本的 Windows 进程查询解决方案。通过 `taskls.sh` Bash 脚本和 `taskls.bat` 批处理文件，实现了在 Windows 环境下快速检索和管理进程信息的功能。

## 文件说明

```
windows-shell/
├── taskls.sh          # 主要的 Bash 脚本文件
├── taskls.bat         # Windows 批处理封装器
└── README.md          # 本说明文档
```

## 功能特点

### 🔍 智能进程查询
- **模糊匹配**：支持进程名的模糊匹配，只需输入部分关键字即可
- **详细信息**：获取进程的完整信息，包括 PID、路径、命令行等
- **PowerShell 集成**：利用 PowerShell 和 WMI 接口获取准确的进程数据

### 📤 多种输出方式
- **控制台输出**：默认在终端直接显示查询结果
- **文件输出**：将结果保存到带时间戳的文本文件
- **剪贴板输出**：将结果复制到 Windows 剪贴板

### 🔄 双重环境支持
- **Bash 环境**：在 Git Bash、WSL、Cygwin 等环境中运行 `taskls.sh`
- **Windows 环境**：通过 `taskls.bat` 在 CMD 或 PowerShell 中运行

## 环境要求

### 必需软件
- **操作系统**：Windows 10 / 11
- **PowerShell**：系统内置，需要能够访问 `powershell.exe`
- **Git Bash**：用于在 Windows 环境中运行 Bash 脚本

### 可选环境
- **WSL (Windows Subsystem for Linux)**
- **Cygwin**
- 其他支持 Bash 的环境

### 系统要求
- 已启用剪贴板命令 `clip`（Windows 默认自带）
- 具有访问 PowerShell 的权限

## 安装配置

### 1. 下载文件
将 `windows-shell` 目录复制到合适的位置，或者单独使用其中的脚本文件。

### 2. 设置执行权限（Bash 环境）
```bash
chmod +x taskls.sh
```

### 3. 添加到 PATH（可选）
为了方便使用，可以将脚本所在目录添加到系统 PATH 环境变量中。

## 使用方法

### Bash 环境使用（推荐）

#### 基本语法
```bash
./taskls.sh [选项] <进程名关键字>
```

#### 参数说明
- `-o`：将查询结果输出到文件
- `-p`：将查询结果复制到剪贴板
- `<进程名关键字>`：用于模糊匹配的进程名

#### 使用示例

**基本查询**
```bash
./taskls.sh chrome
```

**输出到文件**
```bash
./taskls.sh -o node
```

**复制到剪贴板**
```bash
./taskls.sh -p code
```

**同时输出到文件和剪贴板**
```bash
./taskls.sh -op powershell
```

### Windows 命令行使用

#### 基本语法
```cmd
taskls.bat [选项] <进程名关键字>
```

**注意**：`taskls.bat` 会自动调用 Git Bash 来执行 `taskls.sh`，因此需要确保系统中已安装 Git Bash。

#### 使用示例

**在 CMD 中查询**
```cmd
taskls.bat chrome
```

**在 PowerShell 中查询并保存文件**
```powershell
taskls.bat -o node
```

## 输出信息说明

查询结果会显示以下信息：

```
进程名: chrome
ID: 12345
进程名(完整): chrome.exe
启动时间: 2025/01/15 09:32:18
路径: C:\Program Files\Google\Chrome\Application\chrome.exe
命令行: "C:\Program Files\Google\Chrome\Application\chrome.exe" --profile-directory=Default

进程名: chrome
ID: 12346
进程名(完整): chrome.exe
启动时间: 2025/01/15 09:32:20
路径: C:\Program Files\Google\Chrome\Application\chrome.exe
命令行: "C:\Program Files\Google\Chrome\Application\chrome.exe" --type=utility ...
```

## 输出文件格式

当使用 `-o` 选项时，会生成以下格式的文件名：
```
process_info_<进程名>_<时间戳>.txt
```

示例：
```
process_info_chrome_20250130_143022.txt
```

## 技术实现

### 查询机制
脚本通过以下步骤获取进程信息：

1. **进程匹配**：使用 PowerShell 的 `Get-Process -Name *<关键字>*` 进行模糊匹配
2. **信息收集**：通过 WMI 接口获取命令行和详细信息
3. **结果格式化**：将信息整理为易读的文本格式
4. **输出生成**：根据参数选择输出方式

### 核心技术栈
- **Shell 脚本**：Bash 脚本处理参数和逻辑控制
- **PowerShell**：Windows 进程查询和 WMI 接口
- **Windows API**：剪贴板操作 (`clip` 命令)

## 故障排除

### 常见问题

**Q: 提示 "命令未找到" 或 "无法执行"**
A:
- 检查是否正确安装了 Git Bash
- 确认脚本文件具有执行权限
- 在 Git Bash 中运行而不是 CMD

**Q: WSL 中出现 `UtilBindVsockAnyPort` 错误**
A: 这是 WSL 与 Windows 通信的问题：
- 确认 WSL 互操作功能已启用
- 尝试更新 WSL 版本
- 在 Windows Terminal 中运行

**Q: 查询结果为空**
A:
- 检查输入的进程名关键字是否正确
- 尝试使用更短的关键词（如 `chrome` 而不是 `chrome.exe`）
- 确认该进程确实在运行

**Q: 剪贴板功能不工作**
A:
- 确认系统中存在 `clip` 命令
- 尝试重启终端或系统
- 某些精简版 Windows 可能需要手动安装剪贴板工具

**Q: PowerShell 执行策略限制**
A: 如果遇到 PowerShell 执行策略问题，脚本已使用 `-ExecutionPolicy Bypass` 参数绕过。如果仍有问题，可以：
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### 调试技巧

1. **单独测试 PowerShell**：
```powershell
powershell.exe -Command "Get-Process -Name *chrome*"
```

2. **测试 WMI 查询**：
```powershell
powershell.exe -Command "Get-WmiObject -Class Win32_Process"
```

3. **查看脚本执行详情**：
在脚本中添加 `set -x` 来查看详细执行过程。

## 使用场景

### 系统管理
- **进程监控**：快速查看特定进程的运行状态
- **故障排查**：分析进程启动参数和资源使用
- **安全审计**：检查可疑进程和命令行参数

### 开发调试
- **应用调试**：查看开发工具进程的启动参数
- **环境检查**：确认开发服务器和相关工具状态
- **性能分析**：收集进程运行信息用于性能优化

### 日常使用
- **进程管理**：快速查找和了解系统中运行的程序
- **自动化脚本**：作为其他脚本的组件使用
- **系统清理**：识别不需要的进程

## 高级用法

### 批量查询
创建批处理脚本进行多进程查询：

```batch
@echo off
echo 查询开发工具进程...
taskls.bat -o node
taskls.bat -o code
taskls.bat -o chrome
echo 查询完成！
pause
```

### 定时监控
结合 Windows 任务计划程序实现定时进程监控：

```batch
@echo off
cd /d "C:\path\to\windows-shell"
taskls.bat -op important_process
```

### 集成到其他工具
将脚本输出作为其他工具的输入：

```bash
# 获取所有 chrome 进程的 PID
./taskls.sh chrome | grep "ID:" | awk '{print $2}'
```

## 版本历史

### v1.0.0
- 初始版本
- 基本的进程查询功能
- 支持文件和剪贴板输出
- Git Bash 集成

## 贡献指南

欢迎提交 Issue 和 Pull Request！

### 开发环境
- Windows 10/11
- Git Bash
- PowerShell 5.0+

### 提交规范
- 提供清晰的问题描述和复现步骤
- 包含系统环境信息
- 如有代码修改，请确保兼容性

## 许可证

本项目基于 MIT 许可证开源。

## 相关链接

- [TaskList Plus (uTools 版本)](../README.md) - 图形界面的进程查询工具
- [PowerShell Get-Process 文档](https://docs.microsoft.com/powershell/module/microsoft.powershell.management/get-process)
- [Git for Windows 官网](https://gitforwindows.org/)

---

**Windows Shell 进程查询工具** - 命令行时代的进程管理利器！