# Ubuntu 多功能基础镜像

本镜像基于 Ubuntu 官方镜像，预装常用命令行工具，适合作为开发、测试、CI/CD 或进一步定制的基础镜像。

## 已集成工具
- bash
- curl
- tar
- gzip
- xz-utils
- wget
- iproute2
- ca-certificates

## 用法

### 1. 构建镜像

可通过 `UBUNTU_VERSION` 构建参数指定 Ubuntu 版本，默认 22.04。

```bash
docker build -t yourname/ubuntu:22.04-yyyymmdd .
# 或指定版本
# docker build --build-arg UBUNTU_VERSION=20.04 -t yourname/ubuntu:20.04-yyyymmdd .

docker build --build-arg UBUNTU_VERSION=24.04 -t benyoo/ubuntu:24.04-20250807 .
docker build --build-arg UBUNTU_VERSION=22.04 -t benyoo/ubuntu:22.04-20250807 .
docker build --build-arg UBUNTU_VERSION=20.04 -t benyoo/ubuntu:20.04-20250807 .
docker build --build-arg UBUNTU_VERSION=18.04 -t benyoo/ubuntu:18.04-20250807 .
```

### 2. 运行容器

```bash
docker run -it yourname/ubuntu:22.04-yyyymmdd
```

### 3. 主要命令验证

镜像构建时已自动验证各工具版本。

## 变量说明
- `UBUNTU_VERSION`：可选，指定 Ubuntu 版本号（如 24.04、22.04、20.04 等）。

## 适用场景
- 作为 CI/CD 基础镜像
- 作为开发环境基础镜像
- 进一步集成 JDK、Python、Node.js 等运行环境

## 参考
- [Ubuntu Docker Hub](https://hub.docker.com/_/ubuntu)

---
如需扩展更多工具或定制需求，请修改 Dockerfile 并重新构建。
