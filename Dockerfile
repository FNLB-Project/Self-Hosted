FROM docker.io/oven/bun:latest@sha256:01967713f1169462f5d7a800801b3371a1061262bb44b9425a9049cee5d8eed8 AS builder
WORKDIR /app

ENV NODE_ENV=production

COPY bun.lock package.json ./

RUN bun install --production --frozen-lockfile --ignore-scripts

COPY src ./src

RUN mkdir -p .fnlb && chown -R 65532:65532 /app

FROM docker.io/oven/bun:distroless@sha256:68cb4fac8a13b70a8f4921ef471fef7978959debf5b7381210665a873b354df2
WORKDIR /app

COPY --from=builder --chown=65532:65532 /app /app

USER 65532:65532

CMD ["src/index.js"]
