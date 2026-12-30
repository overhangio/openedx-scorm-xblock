test: ## Run unit tests
	python -m pytest

upgrade-vendor: ## Upgrade vendor js dependencies
	npm update
	npm install
	cp node_modules/renderjson/renderjson.js openedxscorm/static/js/vendor

changelog:
	scriv collect

changelog-entry:
	scriv create
