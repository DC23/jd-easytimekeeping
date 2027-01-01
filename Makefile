INPUT_DIR=./src/

# For now, I only want to document functions in timekeeper.mjs
# INPUT_FILES=$(wildcard $(INPUT_DIR)*.mjs)
INPUT_FILES=$(INPUT_DIR)timekeeper.mjs

PUBLIC_API_OPTIONS= build --access public --format md --markdown-toc-max-depth 3
OUTPUT_DIR=./documentation/
ALL_DOC_FILES=$(addprefix $(OUTPUT_DIR),$(addsuffix .md, $(basename $(notdir $(INPUT_FILES)))))

api: $(ALL_DOC_FILES)

echo:
	@echo $(INPUT_FILES)
	@echo
	@echo $(ALL_DOC_FILES)

lint:
	npx --no-install documentation lint $(INPUT_FILES)

$(OUTPUT_DIR)%.md: $(INPUT_DIR)%.mjs
	@echo "$^ --> $@"
	npx --no-install documentation $(PUBLIC_API_OPTIONS) $^ > $@

.PHONY: clean
clean:
	node -e "process.argv.slice(1).forEach(f => fs.rmSync(f, { force: true }))" $(ALL_DOC_FILES)

yml2ldb:
	npm run pullYMLtoLDB --if-present

ldb2yml:
	npm run pushLDBtoYML --if-present