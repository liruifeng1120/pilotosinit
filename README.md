# OP配置操作系统环境（免梯子）


## **快速配置命令：**


### 1、代理clone代码
```
git clone --recurse-submodules https://bgithub.xyz/MM-X/sunnypilot-pc.git -b master-new-pc-dev
```

### 2、替换操作系统为国内源
备份原始源文件
```
sudo mv /etc/apt/sources.list.d/ubuntu.sources /etc/apt/sources.list.d/ubuntu.sources.bak
```
以下为1条命令，全部一起复制粘贴到终端运行
```
sudo cat <<'EOF' > /etc/apt/sources.list.d/ubuntu.sources
Types: deb
URIs: http://mirrors.tuna.tsinghua.edu.cn/ubuntu/
Suites: noble noble-updates noble-backports
Components: main restricted universe multiverse
Signed-By: /usr/share/keyrings/ubuntu-archive-keyring.gpg

Types: deb
URIs: http://mirrors.tuna.tsinghua.edu.cn/ubuntu/
Suites: noble-security
Components: main restricted universe multiverse
Signed-By: /usr/share/keyrings/ubuntu-archive-keyring.gpg
EOF
```


### 3、python配置
```
export UV_Installer_GHE__Base_URL="https://ghfast.top/https://github.com"
export UV_INDEX_URL=https://pypi.tuna.tsinghua.edu.cn/simple
export EXTRA_INDEX_URL=https://pypi.tuna.tsinghua.edu.cn/simple
export UV_HTTP_TIMEOUT=600
export PIP_INDEX_URL=https://pypi.tuna.tsinghua.edu.cn/simple
export PIP_TRUSTED_HOST=pypi.tuna.tsinghua.edu.cn
```

### 4、运行op
```
cd sunnypilot-pc
tools/op.sh setup && tools/op.sh venv 
tools/op.sh build && apt install pocl-opencl-icd -y 
USE_WEBCAM=1 system/manager/manager.py
```

&nbsp;

# 想了解原理可以往下看

&nbsp;

### 一、GitHub代理配置

1.  **通过镜像下载代码**
    
    * * *
    
    ```
    git clone --recurse-submodules https://bgithub.xyz/commaai/openpilot.git
    git clone --recurse-submodules https://bgithub.xyz/MM-X/sunnypilot-pc.git -b master-new-pc-dev
    
    ```
    
2.  **获取代理列表**：（也可以用下面的方法）
    
    ```
    curl -s https://status.akams.cn/status/services | grep -oP '(?<=window\.preloadData = ).*(?=;)' | \
    sed "s/'/\"/g" |jq -r '.publicGroupList[] | select(.name != "Docker 公益镜像") | .monitorList[]? | .url' |grep -E '^(http|https)://[^/"]+$'
    ```
    
    1.  **说明**：该命令从status.akams..cn获取GitHub代理服务器列表。确保curl正常工作，且返回有效的URL地址，还可以使用浏览器打开\[https://github.akams.cn/\]查询代理列表。
    2.  **注意事项**：如果无法解析JSON数据或没有返回结果，可能需要检查网络连接或使用其他方法获取代理列表。
3.  **使用代理克隆仓库**：
    
    ```
    git clone --recurse-submodules https://ghfast.top/https://github.com/commaai/openpilot.git
    git clone --recurse-submodules https://ghfast.top/https://github.com/MM-X/sunnypilot-pc.git -b master-new-pc-dev
    ```
    
    1.  **说明**：将`https://ghfast.top`替换为实际获取的代理URL，用于加速克隆GitHub仓库。
    2.  **注意事项**：上述都是免费代理地址稳定性一般，如果无法使用请更换其他代理地址。

### 二、UV安装和源配置

1.  **设置UV环境变量**：
    
    ```
    export UV_INSTALLER_GHE__Base_URL="https://ghfast.top/https://github.com"
    ```
    
    - **说明**：指定UV工具使用GitHub代理地址进行安装。
    - **注意事项**：确保UV工具已安装，否则需要先进行安装。
2.  **更换UV源**：
    
    ```
    export UV_INDEX_URL=https://pypi.tuna.tsinghua.edu.cn/simple
    export EXTRA_INDEX_URL=https://pypi.tuna.tsinghua.edu.cn/simple
    ```
    
    - **说明**：配置UV使用国内清华的PyPI镜像源，加速软件包下载。
3.  **调整超时时间**：
    
    ```
    export UV_HTTP_TIMEOUT=600
    ```
    
    - **说明**：将HTTP请求的超时时间设置为600秒，避免因网络延迟导致下载失败。
        
    - **注意事项**：根据实际网络情况，可适当调整超时时间。
        

### 三、更换APT源

1.  **备份现有源文件**：
    
    ```
    sudo mv /etc/apt/sources.list.d/ubuntu.sources /etc/apt/sources.list.d/ubuntu.sources.bak
    ```
    
    - **说明**：备份当前的APT源配置，以防万一需要恢复。
2.  **设置新的APT源**：  
    拷贝以下命令替换ubuntu.sources：
    
    ```
    sudo cat <<'EOF' > /etc/apt/sources.list.d/ubuntu.sources
    Types: deb
    URIs: http://mirrors.tuna.tsinghua.edu.cn/ubuntu/
    Suites: noble noble-updates noble-backports
    Components: main restricted universe multiverse
    Signed-By: /usr/share/keyrings/ubuntu-archive-keyring.gpg
    
    Types: deb
    URIs: http://mirrors.tuna.tsinghua.edu.cn/ubuntu/
    Suites: noble-security
    Components: main restricted universe multiverse
    Signed-By: /usr/share/keyrings/ubuntu-archive-keyring.gpg
    EOF
    ```
    
    - **说明**：使用国内清华大学镜像站作为新的APT源，加速软件包下载。
3.  **更新APT缓存列表索引**：
    
    ```
    apt update -y
    ```
    
    - **说明**：更新APT包列表缓存。

### 四、设置pip镜像源

1.  **配置pip使用国内镜像**：
    
    ```
    export PIP_INDEX_URL=https://pypi.tuna.tsinghua.edu.cn/simple
    export PIP_TRUSTED_HOST=pypi.tuna.tsinghua.edu.cn
    ```
    
    - **说明**：更换pip默认使用清华大学的PyPI镜像，加速第三方包的安装。
    - **注意事项**：可以通过`pip config list`检查配置是否生效。

### 五、环境变量（永久配置）

除了APT配置外，其他环境变量（如UV和pip的配置）在关闭当前终端后会失效。如果希望这些设置长期有效，可以将它们添加到~/.bashrc文件中：

```
echo 'export UV_Installer_GHE__Base_URL="https://ghfast.top/https://github.com"' >> ~/.bashrc 
echo 'export UV_INDEX_URL=https://pypi.tuna.tsinghua.edu.cn/simple' >> ~/.bashrc 
echo 'export EXTRA_INDEX_URL=https://pypi.tuna.tsinghua.edu.cn/simple' >> ~/.bashrc 
echo 'export UV_HTTP_TIMEOUT=600' >> ~/.bashrc 
echo 'export PIP_INDEX_URL=https://pypi.tuna.tsinghua.edu.cn/simple' >> ~/.bashrc 
echo 'export PIP_TRUSTED_HOST=pypi.tuna.tsinghua.edu.cn' >> ~/.bashrc 
source ~/.bashrc
```

### 六、安装Openpilot

参考链接：

- https://bgithub.xyz/commaai/openpilot/blob/master/tools/README.md
- https://bgithub.xyz/commaai/openpilot/tree/master/tools/webcam