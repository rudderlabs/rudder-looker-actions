# syntax=docker/dockerfile:1@sha256:4edf897a3ffa55b89f906fc8cc78afdb3f1834cc9c7083565e611a8a7d5fe99e
# check=error=true

# This tag is the one exact Node version. .nvmrc and package.json name only its major; scripts/check-node-version.sh checks them.
FROM node:24.22.1-alpine3.24@sha256:6a1c190e17215d844926b0677f4bf87273ff7d5e54db06d3b5b5863ab0b09a3d AS base
# Node uses its bundled root store. ca-certificates-bundle 20261020 drops the eMudhra intermediates from the
# system CA store for other tools. apk refuses the install when no bundle at or above that version is available.
RUN apk --no-cache upgrade && apk --no-cache add tini 'ca-certificates-bundle>=20261020'
WORKDIR /code

FROM base AS deps
COPY package.json yarn.lock .yarnrc .npmrc ./
COPY .yarn ./.yarn
RUN yarn install --frozen-lockfile --production && yarn cache clean

# The server runs from src through ts-node. This stage only proves that the sources compile.
FROM deps AS build
COPY tsconfig.json tsconfig.npm.json ./
COPY src ./src
RUN yarn build

FROM base AS runtime
# The app needs no package manager at runtime: drop the npm, corepack and yarn CLIs that ship with the base.
RUN rm -rf /usr/local/lib/node_modules/npm /usr/local/lib/node_modules/corepack \
    /usr/local/bin/npm /usr/local/bin/npx /usr/local/bin/corepack \
    /usr/local/bin/yarn /usr/local/bin/yarnpkg /opt/yarn-v*
COPY --from=deps /code/node_modules ./node_modules
COPY package.json tsconfig.json ./
COPY public ./public
COPY --from=build /code/src ./src
EXPOSE 8080
ENTRYPOINT ["/sbin/tini", "--"]
# The node user (uid 1000) ships with the official image. The app files stay root-owned and read-only to it.
USER 1000:1000
CMD ["node", "./node_modules/ts-node/dist/bin.js", "./src/boot.ts"]
