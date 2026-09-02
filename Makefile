FONTS_DIR := assets/fonts
SRC_DIR := src
OUT_DIR := pdfs
TYPST := typst

CARDS := agy-card claude-code-card codex-card
PDFS := $(addprefix $(OUT_DIR)/, $(addsuffix .pdf, $(CARDS)))

.PHONY: all clean verify $(CARDS) watch-agy watch-claude watch-codex help

all: $(PDFS)

$(OUT_DIR)/%.pdf: $(SRC_DIR)/%.typ $(SRC_DIR)/template.typ
	@mkdir -p $(OUT_DIR)
	$(TYPST) compile --font-path $(FONTS_DIR) $< $@
	@echo "✓ Compiled: $@"

agy: $(OUT_DIR)/agy-card.pdf
claude: $(OUT_DIR)/claude-code-card.pdf
codex: $(OUT_DIR)/codex-card.pdf

watch-agy:
	$(TYPST) watch --font-path $(FONTS_DIR) $(SRC_DIR)/agy-card.typ $(OUT_DIR)/agy-card.pdf

watch-claude:
	$(TYPST) watch --font-path $(FONTS_DIR) $(SRC_DIR)/claude-code-card.typ $(OUT_DIR)/claude-code-card.pdf

watch-codex:
	$(TYPST) watch --font-path $(FONTS_DIR) $(SRC_DIR)/codex-card.typ $(OUT_DIR)/codex-card.pdf

verify: all
	@echo "Verifying 1-page constraints..."
	@for c in $(CARDS); do \
		$(TYPST) compile --font-path $(FONTS_DIR) --format png --ppi 150 $(SRC_DIR)/$$c.typ $(OUT_DIR)/page-check-{p}.png; \
		PAGES=$$(ls $(OUT_DIR)/page-check-*.png 2>/dev/null | wc -l | tr -d ' '); \
		rm -f $(OUT_DIR)/page-check-*.png; \
		if [ "$$PAGES" -eq 1 ]; then \
			echo "✓ $$c: 1 page (PASS)"; \
		else \
			echo "✗ $$c: $$PAGES pages (FAIL - Expected 1 page)"; \
			exit 1; \
		fi \
	done
	@echo "All reference cards passed 1-page verification."

clean:
	rm -f $(OUT_DIR)/*.pdf $(OUT_DIR)/*.png
	@echo "Cleaned $(OUT_DIR)/"

help:
	@echo "Available targets:"
	@echo "  make all          - Compile all reference cards to pdfs/"
	@echo "  make verify       - Verify all documents strictly fit on 1 page"
	@echo "  make agy          - Compile Google Antigravity card"
	@echo "  make claude       - Compile Anthropic Claude Code card"
	@echo "  make codex        - Compile OpenAI Codex card"
	@echo "  make watch-agy    - Live watch Antigravity card"
	@echo "  make watch-claude - Live watch Claude Code card"
	@echo "  make watch-codex  - Live watch Codex card"
	@echo "  make clean        - Remove generated outputs in pdfs/"
