FONTS_DIR := assets/fonts
PREVIEWS_DIR := assets/previews
PREVIEW_PPI := 100
SRC_DIR := src
OUT_DIR := pdfs
TYPST := typst
TYPST_FLAGS := --root . --font-path $(FONTS_DIR) --ignore-system-fonts
PYTHON ?= $(shell command -v python3.14 || command -v python3)
TYPST_COMPILE_STRICT := $(PYTHON) scripts/typst_strict.py $(TYPST_FLAGS)
AUDIT_SCRIPT := .agents/skills/usability-of-cards/scripts/audit_card_fonts.py

TEMPLATE_SRC := $(SRC_DIR)/template.typ
VERSION_FILE := VERSION
TOOL_VERSIONS_FILE := tool-versions.toml
RELEASE_CARDS_FILE := release-cards.toml
AUDIT_FLAGS := --version-file $(VERSION_FILE) --tool-versions $(TOOL_VERSIONS_FILE) --release-cards $(RELEASE_CARDS_FILE)
MASTER_AUDIT_FLAGS := --floor 0 --min-margin 0 --max-pages 10 --max-overlap 1.0 --version-file $(VERSION_FILE)
COMMON_DEPS := $(TEMPLATE_SRC) $(VERSION_FILE) $(TOOL_VERSIONS_FILE)

# Single source of truth: <alias>:<path-under-src>
HANDOUT_SPECS := \
	agy:agy/agy-ide-card.typ \
	claude:claude/claude-code-card.typ \
	codex:codex/codex-card.typ \
	egm:egm/egm-card.typ \
	grok-build:grok-build/grok-build-card.typ \
	jj:jj/jj-card.typ

MASTER_SPECS := \
	agy-master:agy/agy-master-card.typ \
	claude-master:claude/claude-code-master-card.typ \
	codex-master:codex/codex-master-card.typ \
	grok-build-master:grok-build/grok-build-master-card.typ

ALL_SPECS := $(HANDOUT_SPECS) $(MASTER_SPECS)

# Derived path helpers (GNU Make 3.81+ compatible)
_spec_alias = $(word 1,$(subst :, ,$(1)))
_spec_rel   = $(word 2,$(subst :, ,$(1)))
_spec_src   = $(SRC_DIR)/$(call _spec_rel,$(1))
_spec_stem  = $(basename $(notdir $(call _spec_rel,$(1))))
_spec_pdf   = $(OUT_DIR)/$(call _spec_stem,$(1)).pdf
_spec_png   = $(PREVIEWS_DIR)/$(call _spec_stem,$(1)).png

ONE_PAGE_CARDS   := $(foreach s,$(HANDOUT_SPECS),$(call _spec_src,$(s)))
ONE_PAGE_PDFS    := $(foreach s,$(HANDOUT_SPECS),$(call _spec_pdf,$(s)))
MASTER_PDFS      := $(foreach s,$(MASTER_SPECS),$(call _spec_pdf,$(s)))
HANDOUT_PREVIEWS := $(foreach s,$(HANDOUT_SPECS),$(call _spec_png,$(s)))
PDFS             := $(foreach s,$(ALL_SPECS),$(call _spec_pdf,$(s)))

.PHONY: all clean verify audit previews check-previews check-versions test-scripts help \
        agy agy-quick agy-ide agy-master \
        claude claude-quick claude-master \
        codex codex-quick codex-master \
        egm egm-quick \
        grok-build grok-build-quick grok-build-master \
        jj jj-quick \
        watch-agy-ide

all: $(PDFS)

# Generate PDF compile + watch-<alias> rules for every card in ALL_SPECS
define CARD_RULES
$(OUT_DIR)/$(3).pdf: $(SRC_DIR)/$(2) $(COMMON_DEPS)
	@mkdir -p $(OUT_DIR)
	@$(TYPST_COMPILE_STRICT) $$< $$@
	@echo "✓ Compiled: $$@"

.PHONY: watch-$(1)
watch-$(1):
	$(TYPST) watch $(TYPST_FLAGS) $(SRC_DIR)/$(2) $(OUT_DIR)/$(3).pdf
endef

# Generate <alias>-quick targets for each handout card
define HANDOUT_ALIAS_RULES
$(1)-quick: $(OUT_DIR)/$(2).pdf
endef

# Generate <alias> targets for each master card
define MASTER_ALIAS_RULES
$(1): $(OUT_DIR)/$(2).pdf
endef

# Generate incremental 100-PPI README preview PNG rules for each handout
define PREVIEW_RULES
$(PREVIEWS_DIR)/$(2).png: $(SRC_DIR)/$(1) $(COMMON_DEPS)
	@mkdir -p $(PREVIEWS_DIR)
	@$(TYPST_COMPILE_STRICT) --format png --ppi $(PREVIEW_PPI) $$< $$@
	@echo "✓ Preview: $$@"
endef

$(foreach s,$(ALL_SPECS),$(eval $(call CARD_RULES,$(call _spec_alias,$(s)),$(call _spec_rel,$(s)),$(call _spec_stem,$(s)))))
$(foreach s,$(HANDOUT_SPECS),$(eval $(call HANDOUT_ALIAS_RULES,$(call _spec_alias,$(s)),$(call _spec_stem,$(s)))))
$(foreach s,$(MASTER_SPECS),$(eval $(call MASTER_ALIAS_RULES,$(call _spec_alias,$(s)),$(call _spec_stem,$(s)))))
$(foreach s,$(HANDOUT_SPECS),$(eval $(call PREVIEW_RULES,$(call _spec_rel,$(s)),$(call _spec_stem,$(s)))))

# Group & convenience aliases (backwards-compatible)
agy: agy-quick agy-master
agy-ide: agy-quick
watch-agy-ide: watch-agy

claude: claude-quick claude-master
codex: codex-quick codex-master
egm: egm-quick
grok-build: grok-build-quick grok-build-master
jj: jj-quick

# Verification targets (validates 1-page, >=6.0pt font floor, font integrity, >=18pt 4-edge margins, clips, metadata, and links)
verify: all
	@echo "Verifying 1-page constraints on handout cards..."
	@for src in $(ONE_PAGE_CARDS); do \
		name=$$(basename $$src .typ); \
		$(TYPST_COMPILE_STRICT) --format png --ppi 150 $$src $(OUT_DIR)/page-check-{p}.png; \
		PAGES=$$(ls $(OUT_DIR)/page-check-*.png 2>/dev/null | wc -l | tr -d ' '); \
		rm -f $(OUT_DIR)/page-check-*.png; \
		if [ "$$PAGES" -eq 1 ]; then \
			echo "✓ $$name: 1 page (PASS)"; \
		else \
			echo "✗ $$name: $$PAGES pages (FAIL - Expected 1 page)"; \
			exit 1; \
		fi \
	done
	@echo "Auditing handout typography, font integrity, 4-edge margins, clips, metadata, and links..."
	@$(PYTHON) $(AUDIT_SCRIPT) -q $(AUDIT_FLAGS) $(ONE_PAGE_PDFS)
	@echo "Auditing master catalog font integrity, clips, metadata, and links..."
	@$(PYTHON) $(AUDIT_SCRIPT) -q $(MASTER_AUDIT_FLAGS) $(MASTER_PDFS)
	@echo "All reference cards passed 1-page, typography, margin, clip, metadata, and link verification."

audit: all
	@$(PYTHON) $(AUDIT_SCRIPT) $(AUDIT_FLAGS) $(ONE_PAGE_PDFS)
	@$(PYTHON) $(AUDIT_SCRIPT) $(MASTER_AUDIT_FLAGS) $(MASTER_PDFS)

previews: $(HANDOUT_PREVIEWS)
	@echo "✓ All README previews up to date in $(PREVIEWS_DIR)/"

check-previews:
	@echo "Checking README preview PNG freshness ($(PREVIEW_PPI) PPI)..."
	@tmpdir=$$(mktemp -d); trap 'rm -rf "$$tmpdir"' EXIT; stale=0; \
	for src in $(ONE_PAGE_CARDS); do \
		stem=$$(basename "$$src" .typ); \
		$(TYPST_COMPILE_STRICT) --format png --ppi $(PREVIEW_PPI) "$$src" "$$tmpdir/$$stem.png"; \
		if [ ! -f "$(PREVIEWS_DIR)/$$stem.png" ] || ! cmp -s "$$tmpdir/$$stem.png" "$(PREVIEWS_DIR)/$$stem.png"; then \
			echo "✗ Stale preview: $(PREVIEWS_DIR)/$$stem.png (run 'make previews')"; \
			stale=1; \
		else \
			echo "✓ Fresh preview: $(PREVIEWS_DIR)/$$stem.png"; \
		fi; \
	done; \
	exit $$stale

check-versions:
	@$(PYTHON) scripts/check_tool_versions.py

test-scripts:
	@$(PYTHON) -m unittest discover -s tests -v

clean:
	rm -f $(OUT_DIR)/*.pdf $(OUT_DIR)/*.png
	@echo "Cleaned $(OUT_DIR)/"

help:
	@echo "Available targets:"
	@echo "  make all                 - Compile all reference cards to pdfs/"
	@echo "  make verify              - Verify 1-page, >=6.0pt font floor, and 4-edge printer margins"
	@echo "  make audit               - Run verbose font & 4-edge margin audit across all 1-pagers"
	@echo "  make previews            - Regenerate 100 PPI README preview PNGs for all 6 handouts"
	@echo "  make check-previews      - Verify assets/previews/*.png match current handout sources"
	@echo "  make check-versions      - Compare tool-versions.toml against upstream stable & beta releases"
	@echo "  make test-scripts        - Run unit tests for repository automation scripts"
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
	@echo "  make grok-build          - Compile both Grok Build cards (quick & master)"
	@echo "  make grok-build-quick    - Compile Grok Build 1-page handout card"
	@echo "  make grok-build-master   - Compile Grok Build master catalog card"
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
	@echo "  make watch-grok-build    - Live watch Grok Build handout card"
	@echo "  make watch-grok-build-master - Live watch Grok Build master card"
	@echo "  make watch-jj            - Live watch Jujutsu handout card"
	@echo "  make clean               - Remove generated outputs in pdfs/"
