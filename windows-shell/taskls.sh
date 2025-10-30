#!/bin/bash

# 默认输出到控制台
output_to_file=false
output_to_clipboard=false
process_name=""

# 解析命令行参数
while getopts "op" opt; do
    case $opt in
        o)
            output_to_file=true
            ;;
        p)
            output_to_clipboard=true
            ;;
        \?)
            echo "错误：未知参数"
            echo "用法：$0 [-o] [-p] <进程名>"
            echo "  -o: 结果输出到当前目录"
            echo "  -p: 结果输出到剪切板"
            echo "  例如：$0 -o node (将结果保存到当前目录的文件中)"
            echo "        $0 -p node (将结果复制到剪切板)"
            echo "        $0 -op node (将结果保存到当前目录并复制到剪切板)"
            exit 1
            ;;
    esac
done

# 获取进程名参数（在选项之后）
shift $((OPTIND-1))

# 检查是否提供了进程名参数
if [ $# -eq 0 ]; then
    echo "错误：请提供进程名作为参数"
    echo "用法：$0 [-o] [-p] <进程名>"
    echo "  -o: 结果输出到当前目录"
    echo "  -p: 结果输出到剪切板"
    echo "  例如：$0 -o node (将结果保存到当前目录的文件中)"
    echo "        $0 -p node (将结果复制到剪切板)"
    echo "        $0 -op node (将结果保存到当前目录并复制到剪切板)"
    exit 1
fi

process_name="$1"

# 使用PowerShell获取进程信息并进行模糊匹配
result=$(powershell.exe -ExecutionPolicy Bypass -Command "
try {
    [array]\$processes = Get-Process -Name *$process_name* -ErrorAction SilentlyContinue
    if (\$processes.Count -gt 0) {
        foreach (\$proc in \$processes) {
            # 使用WMI获取命令行信息
            \$wmiproc = Get-WmiObject -Class Win32_Process -Filter \"ProcessId = \$(\$proc.Id)\" -ErrorAction SilentlyContinue
            Write-Output \"进程名: \$(\$proc.Name)\"
            Write-Output \"ID: \$(\$proc.Id)\"
            Write-Output \"进程名(完整): \$(\$proc.ProcessName)\"
            Write-Output \"启动时间: \$(\$proc.StartTime)\"
            Write-Output \"路径: \$(if(\$proc.Path){\$proc.Path}else{'N/A'})\"
            Write-Output \"命令行: \$(if(\$wmiproc.CommandLine){\$wmiproc.CommandLine}else{'N/A'})\"
            Write-Output \"\"
        }
    } else {
        Write-Output '未找到匹配的进程'
    }
} catch {
    Write-Output '未能获取进程信息'
}")

# 处理输出
if [ "$output_to_file" = true ]; then
    # 生成文件名，包含时间戳
    timestamp=$(date +"%Y%m%d_%H%M%S")
    output_file="process_info_${process_name}_${timestamp}.txt"
    echo "$result" > "$output_file"
    echo "结果已保存到: $output_file"
fi

if [ "$output_to_clipboard" = true ]; then
    # 将结果复制到剪切板
    echo "$result" | clip
    echo "结果已复制到剪切板"
fi

# 如果没有指定输出选项，则直接输出到控制台
if [ "$output_to_file" = false ] && [ "$output_to_clipboard" = false ]; then
    echo "$result"
fi

exit 0