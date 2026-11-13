# Edge cases. Each line after a tricky one should still highlight normally.

# A backslash continues a comment \
   and this line is still the comment
ESCAPED := a\#b not a comment # but this is
LONG := one \
	two \
	three
after_continuation := yes

# Operators with odd spacing
A=1
B:=2
C ::=3
D   !=  echo 4
E ?= 5
F+=6
override G := 7
private H = 8
export I J K
export L := 9
unexport L
$(DYNAMIC_NAME) := value
VAR_$(SUFFIX) = indexed

# Variable references in every spelling
refs := $(A) ${A} $A $(A:.c=.o) $(A:%.c=%.o) $(subst a,b,$(A)) ${subst a,b,${A}}
auto := $@ $< $^ $+ $? $* $% $(@D) $(@F) $(<D) $(*F) $|
nested := $(shell echo "$(A) (parens) and ,commas" | sed 's/,/;/g')
calls := $(call reverse,$(1),$(2)) $(call ,x)
funcs := $(wildcard *.c) $(filter %.c %.h,$(FILES)) $(filter-out foo,$(FILES)) $(word 2,$(FILES)) $(addprefix -I,$(DIRS)) $(abspath ..) $(basename x.c) $(if $(A),yes,no) $(or $(A),$(B)) $(and $(A),$(B)) $(eval X := 1) $(value A) $(origin A) $(flavor A) $(info hi) $(warning hm) $(error no)
dollar := $$ $$$$ $$HOME
space := $(empty) $(empty)

# Conditionals
ifeq ($(A),1)
x := 1
else ifneq ($(B),2)
x := 2
else ifdef C
x := 3
else ifndef D
x := 4
else
x := 5
endif

ifeq "$(A)" "1"
endif
ifneq '$(A)' '$(B)'
endif
ifeq (,$(strip $(A)))
endif
  ifdef A
  endif

# Include forms
include  a.mk
-include b.mk
sinclude c.mk
include $(wildcard conf.d/*.mk)
vpath %.c src:lib
vpath %.h include
load plugin.so

# Define blocks
define MULTI =
line one $(A)
line two # kept
endef

define MACRO
	@echo "$(1) and $$@"
	$(CC) -o $(2) $(1)
endef

override define OV :=
x
endef

# Rule shapes
.PHONY: a b \
	c d
.ONESHELL:
.SECONDEXPANSION:

all: a b c    # trailing comment
a::  ; echo "same-line recipe"
a::
	echo "double colon"
b c d &: dep1 dep2
	touch $@
$(OBJS): %.o: %.c $$(HEADERS) | $(OUT)
	$(CC) -c $< -o $@
%.o %.d: %.c
	$(CC) -MMD -c $<
foo: CFLAGS += -g
bar baz: export DEBUG := 1
lib%.so: private LDFLAGS = -shared
long_target: dep_one \
             dep_two \
             dep_three
	true
$(addsuffix .x,$(NAMES)): ; @echo $@
*.c: ;
target with spaces\ in\ name: dep\ one
	echo "ok"
a.b-c_d/e: f

# Recipes
shell-things:
	@echo 'single $quoted' "double $$HOME" `uname`
	-@rm -f $(wildcard *.o) 2>/dev/null || true
	@-+echo "prefix soup"
	@if [ -f "$(A)" ]; then echo "yes: $(A)"; else echo no; fi
	@case "$$1" in a) echo A;; *) echo other;; esac
	@echo "$$(date)" $$((1 + 2)) $${HOME:-/root} $${#PATH}
	@x=$$(echo $(A) | tr a-z A-Z); echo $$x
	# a comment line inside a recipe is passed to the shell
	echo done # trailing shell comment
	cat <<-EOF
	text with $(A) and $$B
	EOF
	for i in 1 2 3; do \
		echo $$i; \
	done
	$(MAKE) -C sub all VAR="$(A)" OTHER='$(B)'
	@printf '%s\n' "$@" "$<" "$^"
	true && false || echo "$(call f,$(A))"
	@echo "unterminated quote on purpose: $(A)'s
	@echo "an open quote ends with its recipe line, so this one highlights"
	# comment-only recipe line
	@# silent comment after a prefix
	ls
	if test -f "$(A)"; then \
	  echo "multi-line if"; \
	fi
	while read l; do echo "$$l"; done < list.txt
	echo 'single quotes keep $$shell but expand $(A)'
after-multiline-shell := still make

# After the recipes, plain make syntax must be back
final := $(A)
final-target: final
	@echo $(final)
