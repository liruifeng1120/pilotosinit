#!/bin/bash

# AMD显卡驱动安装脚本

echo "开始安装AMD显卡驱动..."

# 安装amdgpu-install包
echo "1. 安装amdgpu-install包..."
sudo dpkg -i amdgpu-install_6.4.60404-1_all.deb

# 使用apt安装amdgpu-install
echo "2. 使用apt安装amdgpu-install..."
sudo apt install amdgpu-install

# 安装AMD驱动，自动确认
echo "3. 安装AMD驱动程序（自动确认）..."
sudo amdgpu-install --usecase=opencl,rocm -y

# 将当前用户添加到video组
echo "4. 将用户添加到video组..."
sudo usermod -aG video $USER

# 将当前用户添加到render组
echo "5. 将用户添加到render组..."
sudo usermod -aG render $USER

# 安装clinfo工具
echo "6. 安装clinfo工具..."
sudo apt install clinfo

# 列出OpenCL平台信息
echo "7. 列出OpenCL平台信息..."
clinfo -l

echo "AMD显卡驱动安装完成！"
echo "请重新登录或重启系统以使组权限更改生效。"