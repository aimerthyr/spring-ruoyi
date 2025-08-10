#!/bin/bash

# 创建网络（用于前后端通信）
docker network inspect ruoyi-net >/dev/null 2>&1 || docker network create ruoyi-net
# 开启代理，防止网络问题拉取镜像失败
export https_proxy=http://127.0.0.1:7890 http_proxy=http://127.0.0.1:7890 all_proxy=socks5://127.0.0.1:7890
export COMPOSE_BAKE=true
# 启动后端服务
docker-compose -f spring-server/docker-compose.yml up  -d
# 启动前端服务 (cd ./vue3-web && npm run dev 本地启动也可以)
docker-compose -f vue3-web/docker-compose.yml up  -d
