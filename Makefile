# Define variables
JEKYLL_BUILD_COMMAND = bundle exec jekyll build
JEKYLL_SERVE_COMMAND = bundle exec jekyll serve --drafts --watch
JEKYLL_CLEAN_COMMAND = bundle exec jekyll clean
LINT_COMMAND = npx --yes markdownlint-cli2
SPELL_COMMAND = npx --yes cspell --no-progress
MARKDOWN_FILES = "README.md" "_pages/**/*.markdown" "_posts/**/*.markdown"

.PHONY: help build serve clean install update lint spell check

.DEFAULT_GOAL = help

build: ## Build the site in production mode, like GitHub Actions
	JEKYLL_ENV=production $(JEKYLL_BUILD_COMMAND)

serve: ## Serve the site locally with drafts and watch for changes
	$(JEKYLL_SERVE_COMMAND)

clean: ## Remove the _site directory and Jekyll caches
	$(JEKYLL_CLEAN_COMMAND)

install: ## Install the dependencies in Gemfile.lock
	bundle install

update: ## Update all dependencies and Gemfile.lock
	bundle update --all

lint: ## Check the Markdown files for lint errors
	$(LINT_COMMAND) $(MARKDOWN_FILES)

spell: ## Check the Markdown files for spelling errors
	$(SPELL_COMMAND) $(MARKDOWN_FILES)

check: lint spell build ## Run lint, spell, and build before pushing

help: ## Show this help
	@grep -E -h '\s##\s' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'