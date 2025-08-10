FROM node:18-alpine AS build-stage

WORKDIR /app

# 复制 package.json 和 package-lock.json (或 pnpm-lock.yaml 等)
# 这样可以利用 Docker 的层缓存机制，只有在依赖更新时才重新安装
COPY package*.json ./

# 安装项目依赖
RUN npm install

# 复制所有源代码到工作目录
COPY . .

# 执行构建命令，生成生产环境的静态文件
# 这会生成一个 dist 目录
RUN npm run build:prod

# 使用一个非常轻量级的 Nginx 官方镜像
FROM nginx:1.25-alpine AS production-stage

# 复制到 Nginx 的默认网站根目录
COPY --from=build-stage /app/dist /usr/share/nginx/html

# 移除 Nginx 默认的配置文件
RUN rm /etc/nginx/conf.d/default.conf

# 复制我们自定义的 Nginx 配置文件到容器中
COPY nginx.conf /etc/nginx/conf.d

# 暴露 80 端口，这是 Nginx 默认监听的端口
EXPOSE 80

# 容器启动时运行 Nginx 服务
# 'daemon off;' 让 Nginx 在前台运行，这是 Docker 容器的最佳实践
CMD ["nginx", "-g", "daemon off;"]
