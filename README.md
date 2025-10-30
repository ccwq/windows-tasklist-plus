# TaskList Plus - uTools 进程查询工具

## 项目简介

**TaskList Plus** 是基于 [uTools](https://www.u-tools.cn) 平台开发的进程查询和管理工具。通过快捷命令 `tasklist-plus` 启动，提供了一个现代化的图形界面来查看和管理 Windows 进程。

[下载 uTools](https://www.u-tools.cn) | [快捷命令文档](https://www.yuque.com/fofolee/qcdocs3/gsk1fc)

## 主要功能

### 🔍 智能进程查询
- **模糊匹配**：输入进程名关键字即可快速查找相关进程
- **双重筛选**：支持按进程名初次筛选，再按路径或命令行二次精确过滤
- **实时查询**：通过 PowerShell 获取最准确的进程信息

### 📊 详细信息展示
每个进程显示以下详细信息：
- 进程序号
- 进程名称
- 进程 ID (PID)
- 完整进程名
- 启动时间
- 可执行文件路径
- 完整命令行参数

### ⚡ 进程管理功能
- **一键结束进程**：直接从界面结束不需要的进程
- **状态反馈**：实时显示操作结果和状态信息
- **安全提示**：操作前确认机制

### 🎨 现代化界面
- **响应式设计**：自适应不同屏幕尺寸
- **暗色主题支持**：自动适配系统主题
- **可调节窗口高度**：滑动条调整界面高度（360px-960px）
- **优雅的加载动画**：查询时显示加载状态

## 环境要求

- **操作系统**：Windows 10 / 11
- **运行平台**：[uTools](https://www.u-tools.cn) v3.0+
- **PowerShell**：系统内置，无需额外安装
- **快捷命令插件**：需要在 uTools 中安装并配置

## 安装配置

### 1. 安装 uTools
访问 [uTools 官网](https://www.u-tools.cn) 下载并安装 uTools。

### 2. 安装快捷命令插件
在 uTools 中搜索并安装「快捷命令」插件。

### 3. 配置 TaskList Plus
将 `tasklist-plus.html` 文件放置到合适的位置，然后：
1. 打开 uTools
2. 输入 `tasklist-plus` 或配置的快捷命令
3. 工具将自动启动并显示进程查询界面

## 使用方法

### 基本查询流程
1. **启动工具**：在 uTools 中输入 `tasklist-plus`
2. **输入关键字**：在「第一次筛选」输入框中输入进程名关键字（如：`chrome`、`node`、`conhost`）
3. **执行查询**：按回车键或等待自动查询
4. **查看结果**：在下方结果区域查看匹配的进程列表
5. **二次筛选**：如需进一步过滤，在「二次筛选」输入框中输入路径或命令行关键字

### 高级功能

#### 进程管理
- 点击「结束进程」按钮可直接终止选定的进程
- 操作后会显示成功或失败的提示信息

#### 界面调整
- 使用底部的「窗口高度」滑动条调整界面高度
- 支持暗色主题自动切换

## 快捷命令语法

在 uTools 中可以使用以下方式启动：
- `tasklist-plus` - 启动进程查询工具
- `tasklist-plus chrome` - 自动查询包含 "chrome" 的进程

## 技术实现

### 核心技术栈
- **前端**：纯 HTML + CSS + JavaScript
- **查询引擎**：PowerShell + WMI 接口
- **进程管理**：PowerShell Stop-Process 命令
- **UI 框架**：uTools 插件环境 + QuickCommand API

### 安全特性
- 所有进程操作都通过系统级 PowerShell 命令执行
- 输入内容经过严格的 HTML 转义处理
- 错误处理和异常捕获机制完善

## 使用示例

### 查询 Chrome 进程
```
输入: chrome
结果: 显示所有包含 "chrome" 关键字的进程
```

### 精确筛选特定路径的进程
```
第一次筛选: node
第二次筛选: C:\Users\Administrator\
结果: 显示所有 node 进程中，路径包含管理员目录的进程
```

### 结束无响应进程
1. 查询目标进程
2. 找到需要结束的进程
3. 点击对应的「结束进程」按钮
4. 确认操作结果

## 故障排除

### 常见问题

**Q: 无法启动工具？**
A: 确保已正确安装 uTools 和快捷命令插件，并确保 `tasklist-plus.html` 文件存在。

**Q: 进程查询无结果？**
A: 检查输入的关键字是否正确，尝试使用更简短的关键词。

**Q: 无法结束进程？**
A: 确保有足够的系统权限，某些系统进程可能需要管理员权限。

**Q: 界面显示异常？**
A: 尝试调整窗口高度或重启 uTools。

### 系统要求检查
- 确保系统可以访问 PowerShell
- 检查 Windows 服务是否正常运行
- 确认没有被安全软件阻止

## 开发说明

### 项目结构
```
tasklist-plus/
├── tasklist-plus.html    # 主程序文件
├── taskls.sh            # Bash 环境脚本（备用）
├── taskls.bat           # Windows 批处理脚本（备用）
├── ref-doc.md           # 开发参考文档
└── README.md            # 项目说明文档
```

### 扩展开发
工具基于 uTools 插件架构开发，支持：
- 自定义查询条件
- 新增进程操作功能
- 集成更多系统管理工具
- 添加导出和保存功能

## 更新日志

### v1.0.0
- 初始版本发布
- 基础进程查询功能
- 图形化界面
- 进程结束功能
- 响应式设计

## 贡献指南

欢迎提交 Issue 和 Pull Request 来改进这个工具！

### 开发环境
- uTools 开发环境
- PowerShell 测试环境
- 现代浏览器

### 提交规范
- 提供清晰的问题描述
- 包含复现步骤
- 标明系统环境信息

## 许可证

本项目基于 MIT 许可证开源。

## 联系方式

如有问题或建议，请通过以下方式联系：
- 提交 GitHub Issue
- 发送邮件至项目维护者

## 相关链接

### 🔧 命令行版本
如果您更喜欢使用命令行工具，我们提供了基于 Bash 脚本的 Windows Shell 版本：

[📖 Windows Shell 进程查询工具文档](windows-shell/README.md) - 适用于 Git Bash、WSL 和命令行环境的进程查询工具

### 🌐 相关资源
- [uTools 官网](https://www.u-tools.cn) - 高效工具平台
- [快捷命令插件文档](https://www.yuque.com/fofolee/qcdocs3/gsk1fc) - uTools 插件开发指南
- [PowerShell 进程管理文档](https://docs.microsoft.com/powershell/module/microsoft.powershell.management/get-process) - 官方文档

---

**TaskList Plus** - 让 Windows 进程管理变得简单高效！
