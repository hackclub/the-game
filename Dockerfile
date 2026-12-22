# syntax=docker/dockerfile:1

FROM dhi.io/ruby:4-dev AS build

WORKDIR /rails

ENV RAILS_ENV="production" \
    BUNDLE_DEPLOYMENT="1" \
    BUNDLE_PATH="/usr/local/bundle" \
    BUNDLE_WITHOUT="development:test"

COPY --from=dhi.io/bun:1-dev /usr/bin/bun /usr/local/bin/bun

RUN mkdir -p /usr/local/lib && cp "$(find /usr/lib -name libjemalloc.so.2 | head -n1)" /usr/local/lib/libjemalloc.so.2

COPY Gemfile Gemfile.lock ./
RUN bundle install && \
    rm -rf ~/.bundle/ "${BUNDLE_PATH}"/ruby/*/cache "${BUNDLE_PATH}"/ruby/*/bundler/gems/*/.git && \
    bundle exec bootsnap precompile -j 1 --gemfile

COPY package.json bun.lock ./
RUN bun install --frozen-lockfile

COPY . .

RUN bundle exec bootsnap precompile -j 1 app/ lib/ && \
    SECRET_KEY_BASE_DUMMY=1 ruby bin/rails assets:precompile && \
    rm -rf node_modules tmp/cache


FROM dhi.io/ruby:4

WORKDIR /rails

ENV RAILS_ENV="production" \
    BUNDLE_DEPLOYMENT="1" \
    BUNDLE_PATH="/usr/local/bundle" \
    BUNDLE_WITHOUT="development:test" \
    LD_PRELOAD="/usr/local/lib/libjemalloc.so.2" \
    PORT="3000"

COPY --from=build /usr/local/lib/libjemalloc.so.2 /usr/local/lib/libjemalloc.so.2
COPY --from=build --chown=65532:65532 /usr/local/bundle /usr/local/bundle
COPY --from=build --chown=65532:65532 /rails /rails

USER 65532:65532

EXPOSE 3000
ENTRYPOINT ["ruby", "bin/docker-entrypoint"]
CMD ["ruby", "bin/rails", "server", "-b", "0.0.0.0"]
