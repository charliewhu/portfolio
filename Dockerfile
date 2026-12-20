FROM node:25.6-slim

# pnpm from the official image (standalone binary, no npm/corepack)
COPY --from=ghcr.io/pnpm/pnpm:12.21.0 /opt/pnpm /opt/pnpm
RUN for bin in pnpm pn pnpx pnx; do ln -s "/opt/pnpm/$bin" "/usr/local/bin/$bin"; done

WORKDIR /app

# copy dependencies to workdir
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml /app/

# install dependencies as stated in lockfile
RUN pnpm install --frozen-lockfile

# copy project to workdir
COPY . /app/

# build app
RUN pnpm build
