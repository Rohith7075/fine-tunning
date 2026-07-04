# ── AthleteIQ Dockerfile ─────────────────────
# Build with: docker build -t athleteiq .
# Run with:   docker run -p 3000:3000 athleteiq

# ── Stage 1: Build ────────────────────────────
FROM node:20-alpine AS builder

WORKDIR /app

# Copy workspace manifests
COPY package.json package-lock.json ./
COPY athleteiq/package.json ./athleteiq/package.json

# Install dependencies (workspace-aware)
RUN npm ci

# Copy source files
COPY athleteiq/ ./athleteiq/

# Build the Next.js app
RUN npm run build --workspace athleteiq

# ── Stage 2: Production Server ────────────────
FROM node:20-alpine AS runner

WORKDIR /app

# Set to production
ENV NODE_ENV=production

# Create non-root user for security
RUN addgroup --system --gid 1001 nodejs && \
    adduser --system --uid 1001 nextjs

# Copy built assets from builder
COPY --from=builder /app/athleteiq/public ./public
COPY --from=builder --chown=nextjs:nodejs /app/athleteiq/.next/standalone ./
COPY --from=builder --chown=nextjs:nodejs /app/athleteiq/.next/static ./.next/static

USER nextjs

EXPOSE 3000

ENV PORT=3000

CMD ["node", "server.js"]