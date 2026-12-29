# Builds comptons.3dsx with devkitARM and libctru: set DEVKITARM, then `make`.
#   make TRACE=1    also writes sdmc:/3ds/comptons/trace.txt, for finding trouble on a real console
#   make HWTEST=1   waits hang as on a real console, and it closes itself as HOME does. Never give this one out.
# Run `make clean` when switching.
ifeq ($(strip $(DEVKITARM)),)
$(error Set DEVKITARM, for example: export DEVKITARM=/opt/devkitpro/devkitARM)
endif
OPT ?= -O2
TOPDIR := $(CURDIR)
include $(DEVKITARM)/3ds_rules

ARCH    := -march=armv6k -mtune=mpcore -mfloat-abi=hard -mtp=soft
CFLAGS  := -std=gnu11 $(OPT) -g -Wall -Wextra -Werror=return-type -Werror=frame-larger-than=16384 -mword-relocations -mno-unaligned-access -ffunction-sections $(ARCH) \
           -D__3DS__ -I$(CTRULIB)/include
LDFLAGS := -specs=3dsx.specs -g $(ARCH) -Wl,--gc-sections
ifneq ($(TRACE)$(HWTEST),)
CFLAGS  += -DTRACE
endif
ifneq ($(HWTEST),)
CFLAGS  += -DHWTEST
LDFLAGS += -Wl,--wrap=gspWaitForEvent
endif

NAME := comptons
OBJS := $(patsubst source/%.c,build/%.o,$(wildcard source/*.c))

all: $(NAME).3dsx
$(NAME).3dsx: $(NAME).elf $(NAME).smdh
	3dsxtool $< $@ --smdh=$(NAME).smdh
$(NAME).smdh: Makefile icon.png
	smdhtool --create "Compton's Encyclopedia" "The CD-i program, on a 3DS. Needs your own disc." "comptons-cdi-disasm" icon.png $@
$(NAME).elf: $(OBJS)
	$(CC) $(LDFLAGS) $^ -L$(CTRULIB)/lib -lctru -lm -o $@
build/%.o: source/%.c source/core.h Makefile
	@mkdir -p build
	$(CC) $(CFLAGS) -c $< -o $@
clean:
	rm -rf build $(NAME).elf $(NAME).3dsx $(NAME).smdh
.PHONY: all clean
