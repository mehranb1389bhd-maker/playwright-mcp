FROM node:22-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    libnss3 libnspr4 libatk1.0-0 libatk-bridge2.0-0 libcups2 \
    libdrm2 libxkbcommon0 libxcomposite1 libxdamage1 libxfixes3 \
    libxrandr2 libgbm1 libasound2 libpango-1.0-0 libcairo2 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN npm install -g @playwright/mcp@latest
RUN npx playwright install chromium

ENV PLAYWRIGHT_MCP_HEADLESS=true
ENV PLAYWRIGHT_MCP_NO_SANDBOX=true
ENV PLAYWRIGHT_MCP_PORT=3000
ENV PLAYWRIGHT_MCP_HOST=0.0.0.0

EXPOSE 3000

CMD ["npx", "@playwright/mcp@latest", "--port", "3000", "--host", "0.0.0.0", "--headless", "--no-sandbox"]
