# syntax=docker/dockerfile:1
ARG UPSTREAM
FROM ${UPSTREAM}
ARG UPSTREAM_TAG

ADD --checksum=sha256:48255018b41fc0e965b1115af7e6779bc218bb8a6747d561da800d5022622aa2 https://raw.githubusercontent.com/xiao-villamor/PrintStash/${UPSTREAM_TAG}/LICENSE /usr/share/licenses/printstash/LICENSE
