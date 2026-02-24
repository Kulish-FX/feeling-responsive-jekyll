# Use Debian-based Ruby for glibc (sass-embedded works; Alpine/musl does not)
FROM ruby:3.1-slim

# Install build tools and libs required for native gem extensions
RUN apt-get update -qq && apt-get install -y --no-install-recommends \
    build-essential \
    libssl-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /srv/jekyll

RUN gem install bundler

COPY Gemfile Gemfile.lock ./

# Add glibc platform so sass-embedded gets the correct Dart Sass binary
RUN bundle lock --add-platform x86_64-linux && \
    bundle config set --local deployment true && \
    bundle install

EXPOSE 4000

CMD ["sh", "-c", "bundle install && exec bundle exec jekyll serve --host 0.0.0.0 --force_polling"]
