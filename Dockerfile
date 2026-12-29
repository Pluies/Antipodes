FROM ruby:4.0

WORKDIR /workspace
ENV RAILS_ENV=production \
    BUNDLE_FROZEN=1 \
    BUNDLE_WITHOUT=test

COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY . .
# The real SECRET_KEY_BASE is only provided at runtime, the build uses a throwaway one
RUN SECRET_KEY_BASE_DUMMY=1 bundle exec rake assets:precompile db:migrate db:seed

EXPOSE 3000
# Requires SECRET_KEY_BASE to be set in the environment
CMD ["bundle", "exec", "./script/rails", "s", "-e", "production", "-b", "0.0.0.0"]
