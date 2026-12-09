# AlphaBlog

A small Rails blog used as a personal testing playground: users sign up, write articles,
and admins manage categories and users.

## Stack

- Ruby 4.0 (see `.ruby-version`), Rails 8.1
- SQLite in every environment (local-only app)
- Hotwire Turbo + import maps (no Node.js), Propshaft asset pipeline
- Bootstrap 5.3 (CSS vendored in `vendor/assets/stylesheets`, JS pinned in `config/importmap.rb`)

## Setup

```sh
brew install mise                  # once; then add `eval "$(mise activate zsh)"` to ~/.zshrc
mise settings add idiomatic_version_file_enable_tools ruby   # let mise read .ruby-version
mise install                       # installs the Ruby in .ruby-version
bin/setup                          # bundle install, prepare DB, start server
bin/rails db:seed                  # creates admin@example.com / password123 (admin)
```

Then open http://localhost:3000. Run the server again later with `bin/dev`.

## Tests and checks

```sh
bin/rails test     # test suite
bin/ci             # everything CI runs: rubocop, bundler-audit, importmap audit, brakeman, tests
```

GitHub Actions runs the same checks on every push to `master` and every pull request
(`.github/workflows/ci.yml`).
