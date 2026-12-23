ARG BUILD_FROM=ghcr.io/hassio-addons/base:22.0.0

# ASK-CLI builder
FROM ${BUILD_FROM} AS ask-cli-builder
RUN apk add --no-cache nodejs npm
RUN npm install --loglevel=error -g ask-cli 

# Alexa skill assets
FROM ghcr.io/alams154/music-assistant-skill:0.0.39-beta AS alexa-skill
RUN rm -rf  /app/assets \
            /app/src \
            /app/venv

# Final image
FROM ${BUILD_FROM}
ENV S6_VERBOSITY=0
RUN sed -i 's/=.*//' /etc/apk/world \
    && apk add --no-cache \
    nodejs \
    openssl \
    gnupg \
    python3
WORKDIR /app
COPY --from=ask-cli-builder /usr/local/lib/node_modules/ask-cli /usr/local/lib/node_modules/ask-cli
COPY --from=alexa-skill /app /app
COPY patch.py /tmp/patch.py
RUN ln -s /usr/local/lib/node_modules/ask-cli/dist/bin/ask.js /usr/local/bin/ask \
    && python3 -m venv venv \
    && venv/bin/pip install --upgrade pip \
    && venv/bin/pip install --no-cache-dir -r requirements.txt \
    && python3 /tmp/patch.py && rm /tmp/patch.py
RUN apk add --no-cache --virtual .build-deps git \
    && venv/bin/pip install --no-cache-dir --force-reinstall --no-deps \
       "oscrypto @ git+https://github.com/wbond/oscrypto.git@d5f3437" \
    && apk del .build-deps \
    && venv/bin/python -c "from flask_ask_sdk.skill_adapter import SkillAdapter; print('import OK')"
COPY rootfs /
