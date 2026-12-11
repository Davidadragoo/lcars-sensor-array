# Sensor Array Core: God's Eye View (MIT, github.com/bilawalsidhu/gods-eye-view)
# packaged as a Home Assistant add-on. Built on the device by the Supervisor.
FROM node:24-slim

# The God's Eye View commit this add-on version runs. The project changes
# daily, so the add-on pins one commit and updates deliberately.
ARG GEV_REPO=https://github.com/bilawalsidhu/gods-eye-view.git
ARG GEV_REF=2bfa38465311a67ec61015ae8a14cb2393313820

ENV PUPPETEER_SKIP_DOWNLOAD=1 \
    NODE_ENV=production \
    npm_config_update_notifier=false \
    npm_config_fund=false \
    npm_config_audit=false

RUN apt-get update \
 && apt-get install -y --no-install-recommends git ca-certificates nginx jq curl \
 && rm -rf /var/lib/apt/lists/* \
 && rm -f /etc/nginx/sites-enabled/default

WORKDIR /app
RUN git init -q . \
 && git remote add origin "$GEV_REPO" \
 && git fetch -q --depth 1 origin "$GEV_REF" \
 && git checkout -q FETCH_HEAD \
 && echo "$GEV_REF" > .gev-ref \
 && rm -rf .git

# devDependencies are needed: the Vite preview server hosts the API proxies.
RUN npm ci --include=dev && npm cache clean --force

# Keyless production build baked into the image.
RUN NODE_OPTIONS=--max-old-space-size=3072 npx vite build

COPY rootfs/ /
CMD ["/etc/sensor-array/run.sh"]
