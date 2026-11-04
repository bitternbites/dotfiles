SKILLS_SRC := $(CURDIR)/nvim/skills
COPILOT_SKILLS ?= $(HOME)/.copilot/skills
SKILLS := $(notdir $(patsubst %/,%,$(wildcard $(SKILLS_SRC)/*/)))

.PHONY: install

install:
	@read -r -p "Link skills from $(SKILLS_SRC) into $(COPILOT_SKILLS)? [y/N] " ans; \
	case "$$ans" in [yY]|[yY][eE][sS]) ;; *) echo "Aborted."; exit 1 ;; esac
	mkdir -p "$(COPILOT_SKILLS)"
	@for d in $(SKILLS); do \
		ln -sfnT "$(SKILLS_SRC)/$$d" "$(COPILOT_SKILLS)/$$d" && echo "linked $$d"; \
	done
