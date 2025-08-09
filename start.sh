#!/bin/bash

# 开启代理，防止网络问题拉取镜像失败
export https_proxy=http://127.0.0.1:7890 http_proxy=http://127.0.0.1:7890 all_proxy=socks5://127.0.0.1:7890
# 启动后端服务
docker-compose -f spring-server/docker-compose.yml up  -d

# 启动前端服务（需要等待后端起好服务，需要手动刷新页面）
cd ./vue3-web && npm run dev
