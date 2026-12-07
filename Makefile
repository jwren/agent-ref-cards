FONTS_DIR := assets/fonts
PREVIEWS_DIR := assets/previews
PREVIEW_PPI := 100
SRC_DIR := src
OUT_DIR := pdfs
TYPST := typst
PYTHON ?= $(shell command -v python3.14 || command -v python3)
AUDIT_SCRIPT := .agents/skills/usability-of-cards/scripts/audit_card_fonts.py

AGY_SRC := $(SRC_DIR)/agy/agy-ide-card.typ
AGY_MASTER_SRC := $(SRC_DIR)/agy/agy-master-card.typ
CLAUDE_SRC := $(SRC_DIR)/claude/claude-code-card.typ
CLAUDE_MASTER_SRC := $(SRC_DIR)/claude/claude-code-master-card.typ
CODEX_SRC := $(SRC_DIR)/codex/codex-card.typ
CODEX_MASTER_SRC := $(SRC_DIR)/codex/codex-master-card.typ
EGM_SRC := $(SRC_DIR)/egm/egm-card.typ
JJ_SRC := $(SRC_DIR)/jj/jj-card.typ
TEMPLATE_SRC := $(SRC_DIR)/template.typ
VERSION_FILE := VERSION
COMMON_DEPS := $(TEMPLATE_SRC) $(VERSION_FILE)

PDFS := $(OUT_DIR)/agy-ide-card.pdf $(OUT_DIR)/agy-master-card.pdf \
        $(OUT_DIR)/claude-code-card.pdf $(OUT_DIR)/claude-code-master-card.pdf \
        $(OUT_DIR)/codex-card.pdf $(OUT_DIR)/codex-master-card.pdf \
        $(OUT_DIR)/egm-card.pdf \
        $(OUT_DIR)/jj-card.pdf

.PHONY: all clean verify audit previews agy agy-quick agy-ide agy-master \
        claude claude-quick claude-master \
        codex codex-quick codex-master \
        egm egm-quick \
        jj jj-quick \
        watch-agy watch-agy-ide watch-agy-master \
        watch-claude watch-claude-master \
        watch-codex watch-codex-master \
        watch-egm watch-jj help

all: $(PDFS)

$(OUT_DIR)/agy-ide-card.pdf: $(AGY_SRC) $(COMMON_DEPS)
	@mkdir -p $(OUT_DIR)
	$(TYPST) compile --root . --font-path $(FONTS_DIR) $< $@
	@echo "✓ Compiled: $@"

$(OUT_DIR)/agy-master-card.pdf: $(AGY_MASTER_SRC) $(COMMON_DEPS)
	@mkdir -p $(OUT_DIR)
	$(TYPST) compile --root . --font-path $(FONTS_DIR) $< $@
	@echo "✓ Compiled: $@"

$(OUT_DIR)/claude-code-card.pdf: $(CLAUDE_SRC) $(COMMON_DEPS)
	@mkdir -p $(OUT_DIR)
	$(TYPST) compile --root . --font-path $(FONTS_DIR) $< $@
	@echo "✓ Compiled: $@"

$(OUT_DIR)/claude-code-master-card.pdf: $(CLAUDE_MASTER_SRC) $(COMMON_DEPS)
	@mkdir -p $(OUT_DIR)
	$(TYPST) compile --root . --font-path $(FONTS_DIR) $< $@
	@echo "✓ Compiled: $@"

$(OUT_DIR)/codex-card.pdf: $(CODEX_SRC) $(COMMON_DEPS)
	@mkdir -p $(OUT_DIR)
	$(TYPST) compile --root . --font-path $(FONTS_DIR) $< $@
	@echo "✓ Compiled: $@"

$(OUT_DIR)/codex-master-card.pdf: $(CODEX_MASTER_SRC) $(COMMON_DEPS)
	@mkdir -p $(OUT_DIR)
	$(TYPST) compile --root . --font-path $(FONTS_DIR) $< $@
	@echo "✓ Compiled: $@"

$(OUT_DIR)/egm-card.pdf: $(EGM_SRC) $(COMMON_DEPS)
	@mkdir -p $(OUT_DIR)
	$(TYPST) compile --root . --font-path $(FONTS_DIR) $< $@
	@echo "✓ Compiled: $@"

$(OUT_DIR)/jj-card.pdf: $(JJ_SRC) $(COMMON_DEPS)
	@mkdir -p $(OUT_DIR)
	$(TYPST) compile --root . --font-path $(FONTS_DIR) $< $@
	@echo "✓ Compiled: $@"

# Group compilation targets
agy: $(OUT_DIR)/agy-ide-card.pdf $(OUT_DIR)/agy-master-card.pdf
agy-quick: $(OUT_DIR)/agy-ide-card.pdf
agy-ide: $(OUT_DIR)/agy-ide-card.pdf
agy-master: $(OUT_DIR)/agy-master-card.pdf

claude: $(OUT_DIR)/claude-code-card.pdf $(OUT_DIR)/claude-code-master-card.pdf
claude-quick: $(OUT_DIR)/claude-code-card.pdf
claude-master: $(OUT_DIR)/claude-code-master-card.pdf

codex: $(OUT_DIR)/codex-card.pdf $(OUT_DIR)/codex-master-card.pdf
codex-quick: $(OUT_DIR)/codex-card.pdf
codex-master: $(OUT_DIR)/codex-master-card.pdf

egm: $(OUT_DIR)/egm-card.pdf
egm-quick: $(OUT_DIR)/egm-card.pdf

jj: $(OUT_DIR)/jj-card.pdf
jj-quick: $(OUT_DIR)/jj-card.pdf

# Watch targets
watch-agy:
	$(TYPST) watch --root . --font-path $(FONTS_DIR) $(AGY_SRC) $(OUT_DIR)/agy-ide-card.pdf

watch-agy-ide: watch-agy

watch-agy-master:
	$(TYPST) watch --root . --font-path $(FONTS_DIR) $(AGY_MASTER_SRC) $(OUT_DIR)/agy-master-card.pdf

watch-claude:
	$(TYPST) watch --root . --font-path $(FONTS_DIR) $(CLAUDE_SRC) $(OUT_DIR)/claude-code-card.pdf

watch-claude-master:
	$(TYPST) watch --root . --font-path $(FONTS_DIR) $(CLAUDE_MASTER_SRC) $(OUT_DIR)/claude-code-master-card.pdf

watch-codex:
	$(TYPST) watch --root . --font-path $(FONTS_DIR) $(CODEX_SRC) $(OUT_DIR)/codex-card.pdf

watch-codex-master:
	$(TYPST) watch --root . --font-path $(FONTS_DIR) $(CODEX_MASTER_SRC) $(OUT_DIR)/codex-master-card.pdf

watch-egm:
	$(TYPST) watch --root . --font-path $(FONTS_DIR) $(EGM_SRC) $(OUT_DIR)/egm-card.pdf

watch-jj:
	$(TYPST) watch --root . --font-path $(FONTS_DIR) $(JJ_SRC) $(OUT_DIR)/jj-card.pdf

# Verification targets (validates 1-page, >=6.0pt font floor, and >=18pt 4-edge printer margins)
ONE_PAGE_CARDS := $(AGY_SRC) $(CLAUDE_SRC) $(CODEX_SRC) $(EGM_SRC) $(JJ_SRC)
ONE_PAGE_PDFS := $(OUT_DIR)/agy-ide-card.pdf $(OUT_DIR)/claude-code-card.pdf \
                 $(OUT_DIR)/codex-card.pdf $(OUT_DIR)/egm-card.pdf $(OUT_DIR)/jj-card.pdf

verify: all
	@echo "Verifying 1-page constraints on handout cards..."
	@for src in $(ONE_PAGE_CARDS); do \
		name=$$(basename $$src .typ); \
		$(TYPST) compile --root . --font-path $(FONTS_DIR) --format png --ppi 150 $$src $(OUT_DIR)/page-check-{p}.png; \
		PAGES=$$(ls $(OUT_DIR)/page-check-*.png 2>/dev/null | wc -l | tr -d ' '); \
		rm -f $(OUT_DIR)/page-check-*.png; \
		if [ "$$PAGES" -eq 1 ]; then \
			echo "✓ $$name: 1 page (PASS)"; \
		else \
			echo "✗ $$name: $$PAGES pages (FAIL - Expected 1 page)"; \
			exit 1; \
		fi \
	done
	@echo "Auditing font legibility floor (>= 6.0pt) and 4-edge printer margins (>= 18.0pt)..."
	@$(PYTHON) $(AUDIT_SCRIPT) -q $(ONE_PAGE_PDFS)
	@echo "All reference cards passed 1-page, typography, and printer-margin verification."

audit: all
	@$(PYTHON) $(AUDIT_SCRIPT) $(ONE_PAGE_PDFS)

previews:
	@mkdir -p $(PREVIEWS_DIR)
	$(TYPST) compile --root . --font-path $(FONTS_DIR) --format png --ppi $(PREVIEW_PPI) $(AGY_SRC) $(PREVIEWS_DIR)/agy-ide-card.png
	$(TYPST) compile --root . --font-path $(FONTS_DIR) --format png --ppi $(PREVIEW_PPI) $(CLAUDE_SRC) $(PREVIEWS_DIR)/claude-code-card.png
	@echo "✓ Updated README previews in $(PREVIEWS_DIR)/"

clean:
	rm -f $(OUT_DIR)/*.pdf $(OUT_DIR)/*.png
	@echo "Cleaned $(OUT_DIR)/"

help:
	@echo "Available targets:"
	@echo "  make all                 - Compile all reference cards to pdfs/"
	@echo "  make verify              - Verify 1-page, >=6.0pt font floor, and 4-edge printer margins"
	@echo "  make audit               - Run verbose font & 4-edge margin audit across all 1-pagers"
	@echo "  make previews            - Regenerate 100 PPI README preview PNGs in assets/previews/"
	@echo "  make agy                 - Compile both Google Antigravity cards (IDE & master)"
	@echo "  make agy-quick           - Compile Antigravity IDE 1-page handout card"
	@echo "  make agy-ide             - Compile Antigravity IDE 1-page handout card"
	@echo "  make agy-master          - Compile Antigravity master catalog card"
	@echo "  make claude              - Compile both Claude Code cards (quick & master)"
	@echo "  make claude-quick        - Compile Claude Code 1-page handout card"
	@echo "  make claude-master       - Compile Claude Code master catalog card"
	@echo "  make codex               - Compile both OpenAI Codex cards (quick & master)"
	@echo "  make codex-quick         - Compile Codex 1-page handout card"
	@echo "  make codex-master        - Compile Codex master catalog card"
	@echo "  make egm                 - Compile Elephant-Goldfish Model 1-page handout card"
	@echo "  make egm-quick           - Compile Elephant-Goldfish Model 1-page handout card"
	@echo "  make jj                  - Compile Jujutsu (jj) 1-page handout card"
	@echo "  make jj-quick            - Compile Jujutsu (jj) 1-page handout card"
	@echo "  make watch-agy           - Live watch Antigravity IDE handout card"
	@echo "  make watch-agy-ide       - Live watch Antigravity IDE handout card"
	@echo "  make watch-agy-master    - Live watch Antigravity master card"
	@echo "  make watch-claude        - Live watch Claude Code handout card"
	@echo "  make watch-claude-master - Live watch Claude Code master card"
	@echo "  make watch-codex         - Live watch Codex handout card"
	@echo "  make watch-codex-master  - Live watch Codex master card"
	@echo "  make watch-egm           - Live watch Elephant-Goldfish Model handout card"
	@echo "  make watch-jj            - Live watch Jujutsu (jj) handout card"
	@echo "  make clean               - Remove generated outputs in pdfs/"
