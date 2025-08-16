# 构建阶段：使用内置Maven的JDK镜像，避免手动安装Maven
FROM maven:3.8.6-eclipse-temurin-17 AS build
WORKDIR /app
COPY . .
RUN mvn clean package -pl ruoyi-admin -am -DskipTests

# 运行阶段
FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /app/ruoyi-admin/target/*.jar ./ruoyi-admin.jar
RUN mkdir -p /app/uploadPath
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "ruoyi-admin.jar"]
