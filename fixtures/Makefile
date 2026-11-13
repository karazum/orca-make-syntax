# Sample GNU Makefile for trying the grammar. Made up; not from a real project.

# Toolchain -- every assignment operator
CC      := gcc
CXX     ::= g++
AR      = ar
CFLAGS  ?= -O2 -Wall
CFLAGS  += -I$(INCDIR) -DVERSION=\"$(VERSION)\"
GIT_REV != git rev-parse --short HEAD
VERSION  = 1.4.2-$(GIT_REV)

-include local.mk
include config/*.mk $(wildcard extra/*.mk)

PREFIX   ?= /usr/local
SRCDIR   := src
INCDIR   := include
BUILDDIR := build
SRCS     := $(wildcard $(SRCDIR)/*.c)
OBJS     := $(patsubst $(SRCDIR)/%.c,$(BUILDDIR)/%.o,$(SRCS))
DEPS     := $(OBJS:.o=.d)
DIRS     := $(sort $(dir $(OBJS)))
UPPER    := $(foreach w,$(WORDS),$(call to_upper,$(w)))
KIND     := $(if $(DEBUG),debug,release)
HOST     := $(shell uname -s | tr A-Z a-z)

export CFLAGS
export PATH := $(CURDIR)/bin:$(PATH)
unexport GIT_REV

# Pick flags per build kind.
ifeq ($(KIND),debug)
CFLAGS += -g -O0
else ifeq ($(HOST),darwin)
CFLAGS += -mmacosx-version-min=12
else
CFLAGS += -DNDEBUG
endif

ifdef VERBOSE
Q :=
else
Q := @
endif

ifndef PREFIX
$(error PREFIX is not set)
endif

ifneq ($(strip $(SRCS)),)
-include $(DEPS)
endif

# A multi-line variable and a macro with arguments.
define HELP_TEXT
Usage: make [target]
  all      build everything ($(KIND))
  clean    remove $(BUILDDIR)
endef

define compile_rule
$$(BUILDDIR)/$(1).o: $$(SRCDIR)/$(1).c | $$(BUILDDIR)
	$$(Q)$$(CC) $$(CFLAGS) -c $$< -o $$@
endef

.PHONY: all clean install help test
.DEFAULT_GOAL := all
.SUFFIXES:
.DELETE_ON_ERROR:

all: $(BUILDDIR)/app ## build the application

$(BUILDDIR)/app: $(OBJS) | $(BUILDDIR)
	@echo "LD  $@"
	$(Q)$(CC) $(LDFLAGS) -o $@ $^ $(LDLIBS)

# Pattern rule: one object per source file.
$(BUILDDIR)/%.o: $(SRCDIR)/%.c
	@echo "CC  $<"
	$(Q)$(CC) $(CFLAGS) -MMD -MP -c $< -o $@

$(BUILDDIR):
	mkdir -p $@

%.pdf: %.md
	pandoc $< -o $@   # not a make comment: the shell sees it

install: all
	install -d $(DESTDIR)$(PREFIX)/bin
	-install -m 755 $(BUILDDIR)/app $(DESTDIR)$(PREFIX)/bin/app
	+$(MAKE) -C docs install

test: all
	@for t in tests/*.sh; do \
		echo "== $$t"; \
		sh "$$t" || exit 1; \
	done
	@echo "pid $$$$ built at $$(date +%H:%M)"

clean:
	rm -rf $(BUILDDIR)
	-@rm -f *.tmp

help:
	@printf "%s\n" "$(HELP_TEXT)"
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "} {print $$1, $$2}'

$(foreach f,$(NAMES),$(eval $(call compile_rule,$(f))))
