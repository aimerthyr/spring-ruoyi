# 构建阶段
FROM eclipse-temurin:17-jdk AS build
WORKDIR /app
RUN apt-get update && apt-get install -y maven && rm -rf /var/lib/apt/lists/*
COPY . .
RUN mvn clean package -pl ruoyi-admin -am -DskipTests

# 运行阶段
FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /app/ruoyi-admin/target/*.jar ./ruoyi-admin.jar
RUN mkdir -p /app/uploadPath
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "ruoyi-admin.jar"]
