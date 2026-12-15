ARG BASE_IMAGE=python:3.9-alpine
FROM ${BASE_IMAGE}

WORKDIR /dailycheckin

ARG PIP_INDEX_URL=https://pypi.org/simple
ARG APK_MIRROR=

COPY ./docker/start.sh /usr/local/bin

RUN set -ex \
    && if [ -n "$APK_MIRROR" ]; then \
         sed -i "s|https://dl-cdn.alpinelinux.org/alpine|$APK_MIRROR/alpine|g" /etc/apk/repositories; \
       fi \
    && apk update \
    && apk add --no-cache gcc g++ make libffi-dev openssl-dev \
    && ln -sf /usr/share/zoneinfo/Asia/Shanghai /etc/localtime \
    && echo "Asia/Shanghai" > /etc/timezone \
    && chmod +x /usr/local/bin/start.sh \
    && sed -i 's/\r$//' /usr/local/bin/start.sh

# 上游 PyPI 包已停止维护：什么值得买读个人中心会陷入 302 重定向循环。
# 改为从本仓库源码安装，确保修复生效；构建上下文为仓库根目录。
COPY ./requirements.txt ./setup.py ./README.md ./
COPY ./dailycheckin ./dailycheckin
RUN set -ex \
    && PIP_INDEX_URL=${PIP_INDEX_URL} pip install . \
    && ln -sf /usr/local/bin/dailycheckin /usr/bin/dailycheckin

ADD ./docker/ /dailycheckin/

ENTRYPOINT ["start.sh"]
