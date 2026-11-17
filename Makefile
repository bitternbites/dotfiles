SKILLS_SRC := $(CURDIR)/nvim/skills
COPILOT_SKILLS ?= $(HOME)/.copilot/skills
CLAUDE_SKILLS ?= $(HOME)/.claude/skills
SKILLS_DSTS := $(COPILOT_SKILLS) $(CLAUDE_SKILLS)
SKILLS := $(notdir $(patsubst %/SKILL.md,%,$(wildcard $(SKILLS_SRC)/*/SKILL.md)))

.PHONY: install

install:
	@read -r -p "Link skills from $(SKILLS_SRC) into $(SKILLS_DSTS)? [y/N] " ans; \
	case "$$ans" in [yY]|[yY][eE][sS]) ;; *) echo "Aborted."; exit 1 ;; esac
	mkdir -p $(SKILLS_DSTS)
	@for dst in $(SKILLS_DSTS); do \
		for d in $(SKILLS); do \
			ln -sfnT "$(SKILLS_SRC)/$$d" "$$dst/$$d" && echo "linked $$d -> $$dst"; \
		done; \
	done
