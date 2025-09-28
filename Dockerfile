# 使用 Python 3.8 官方镜像作为基础（版本不低于 3.7，且比 3.7 更稳定）
FROM python:3.8-slim

# 设置工作目录
WORKDIR /app

# 将当前目录下的文件复制到容器的 /app 目录
COPY . .

# 安装 Python 依赖（使用清华镜像源加速）
RUN pip install --no-cache-dir -i https://pypi.tuna.tsinghua.edu.cn/simple/ websockets

# 暴露 WebSocket 服务运行的端口
EXPOSE 8081

# 设置容器启动时执行的命令
CMD ["python", "websocket_server.py"]
