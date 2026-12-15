# The XBlock inlines renderjson.js into the page as a plain script, and Studio pages load RequireJS. renderjson's
# UMD footer calls define() anonymously, which RequireJS cannot bind to any module: the next require() on the page
# then throws "Mismatched anonymous define() module", which stops other components' scripts (e.g. Drag and Drop)
# mid-load and leaves the Studio unit page loading forever. scormxblock.js uses the `renderjson` global, so the
# vendored copy keeps only that: the sed below drops the UMD names and footer, and the check after it fails if a
# new renderjson release still calls define().
upgrade-vendor: ## Upgrade vendor js dependencies
	npm update
	npm install
	sed -e 's/^var module, window, define, renderjson=/var renderjson=/' \
		-e 's|^if (define) define({renderjson:renderjson})$$|// UMD footer removed: see upgrade-vendor in the Makefile.|' \
		-e '/^else (module||{}).exports = (window||{}).renderjson = renderjson;$$/d' \
		node_modules/renderjson/renderjson.js > openedxscorm/static/js/vendor/renderjson.js
	@if grep -n 'define(' openedxscorm/static/js/vendor/renderjson.js; then \
		echo "openedxscorm/static/js/vendor/renderjson.js still calls define(): update the sed in upgrade-vendor"; exit 1; fi

changelog:
	scriv collect

changelog-entry:
	scriv create
