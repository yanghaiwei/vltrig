FROM debian:bookworm-slim

WORKDIR /app

# 复制二进制程序
COPY vltrig /app/vltrig

# 复制配置文件
COPY config.json /app/config.json

# 添加执行权限
RUN chmod +x /app/vltrig

# 服务端口（根据实际情况修改）
EXPOSE 3000

# 启动程序
CMD ["./vltrig"]