NASM       := nasm
NASMFLAGS  := -f bin -Wall
NASM_DEFS  := -DLHOST='"$(LHOST)"' -DLPORT='"$(LPORT)"'

CXX        := g++
CXXFLAGS   := -Wall -Wextra -O2

XXD        := xxd
XXDFLAGS   := -p

SRC_DIR    := src
BIN_DIR    := bin

X86_SRCS   := $(wildcard $(SRC_DIR)/x86/*.asm)
X64_SRCS   := $(wildcard $(SRC_DIR)/x64/*.asm)

X86_BINS   := $(patsubst $(SRC_DIR)/x86/%.asm,$(BIN_DIR)/x86/%.bin,$(X86_SRCS))
X64_BINS   := $(patsubst $(SRC_DIR)/x64/%.asm,$(BIN_DIR)/x64/%.bin,$(X64_SRCS))

BINS       := $(X86_BINS) $(X64_BINS)

LOADER_SRC := $(SRC_DIR)/loader.cpp
LOADER_BINS := $(BIN_DIR)/loader_x86 $(BIN_DIR)/loader_x64

.PHONY: all clean rebuild raw

all: $(LOADER_BINS) $(BINS)

# x86 assembly
$(BIN_DIR)/x86/%.bin: $(SRC_DIR)/x86/%.asm | $(BIN_DIR)/x86
	$(NASM) $(NASMFLAGS) $(NASM_DEFS) -o $@ $<

# x64 assembly
$(BIN_DIR)/x64/%.bin: $(SRC_DIR)/x64/%.asm | $(BIN_DIR)/x64
	$(NASM) $(NASMFLAGS) $(NASM_DEFS) -o $@ $<

# x86 loader
$(BIN_DIR)/loader_x86: $(LOADER_SRC) | $(BIN_DIR)
	$(CXX) $(CXXFLAGS) -m32 -o $@ $<

# x64 loader
$(BIN_DIR)/loader_x64: $(LOADER_SRC) | $(BIN_DIR)
	$(CXX) $(CXXFLAGS) -m64 -o $@ $<

# Directories
$(BIN_DIR) $(BIN_DIR)/x86 $(BIN_DIR)/x64:
	mkdir -p $@

# Raw output
raw: $(BINS)
	@for file in $(BINS); do \
		printf '%s:\n' "$$file"; \
		$(XXD) $(XXDFLAGS) "$$file" | tr -d '\n' | sed 's/../\\x&/g'; \
		printf '\n\n'; \
	done

clean:
	rm -rf $(BIN_DIR)

rebuild:
	$(MAKE) clean
	$(MAKE) all