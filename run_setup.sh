#!/bin/bash

# 脚本功能：自动执行一系列安装命令，每个命令执行后间隔2秒

echo "开始执行自动安装脚本..."

# 添加免密码sudo权限
echo "1. 添加免密码sudo权限..."
echo "$LOGNAME ALL=NOPASSWD: ALL" | sudo tee -a /etc/sudoers
sleep 2

# 克隆V9仓库
echo "2. 克隆V9仓库..."
# git clone -b pc-carrot2-v9 --single-branch https://github.com/liruifeng1120/ajouatom.git V9
# git clone -b master-pc --single-branch https://github.com/dmy8100/sunnypilot.git
git clone -b master-pc --single-branch https://github.com/liruifeng1120/sunnypilot.git
sleep 2

# 进入V9目录并执行setup
echo "3. 进入V9目录并执行setup..."
cd V9
tools/op.sh setup
sleep 2

# 激活虚拟环境
echo "4. 激活虚拟环境..."
source .venv/bin/activate
sleep 2

# 编译项目
echo "5. 编译项目..."
scons -u -j$(nproc)

echo "所有命令执行完成！"