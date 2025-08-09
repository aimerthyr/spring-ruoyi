#!/bin/bash

# 开启代理，防止网络问题拉取镜像失败
export https_proxy=http://127.0.0.1:7890 http_proxy=http://127.0.0.1:7890 all_proxy=socks5://127.0.0.1:7890
# 启动后端服务
docker-compose -f spring-server/docker-compose.yml up  -d
