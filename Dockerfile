ARG BUN_TAG=1.3.5-alpine@sha256:7156fcc0cee0194d390bfaf7f0eeda9a5e383e70cc90f31aad3a2440a033d7dc
# Build stage
FROM oven/bun:$BUN_TAG AS builder

LABEL maintainer="github.com/dangdungcntt"
LABEL image="mp4-to-mp3-api"

WORKDIR /app
COPY package.json bun.lock tsconfig.json ./
RUN bun install --frozen-lockfile
COPY src ./src
RUN bun run build

# Runtime stage
FROM oven/bun:$BUN_TAG AS runtime
RUN apk add --no-cache ffmpeg
WORKDIR /app
COPY --from=builder /app/dist ./dist

EXPOSE 3000
CMD ["bun", "run", "dist/index.js"]