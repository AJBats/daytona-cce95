# make reads this before Makefile. On the PC whose own settings name Prime, the testing PC (tools/homerig.py), the long builds and
# tests go there (tools/onprime_make.py, docs/prime.md) and the disc comes back to where it would have been built. Everywhere else, and
# with ONPRIME=here, it is Makefile alone.
RIG := $(wildcard $(subst \,/,$(or $(SATURN_RIG),$(USERPROFILE)/.saturn-rig.json)))
THERE := all disc check test driving-test moved
ASKED := $(or $(MAKECMDGOALS),all)
SENT := $(if $(filter here,$(ONPRIME)),,$(if $(RIG),$(filter $(THERE),$(ASKED))))

ifeq ($(SENT),)
include Makefile
else
.PHONY: $(ASKED) sent
.NOTPARALLEL:
$(SENT): sent
sent:
	@.venv/Scripts/python.exe tools/onprime_make.py $(SENT) $(MAKEOVERRIDES)
$(filter-out $(SENT),$(ASKED)): sent
	@$(MAKE) -f Makefile $@
endif
