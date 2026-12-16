CC      = gcc
CFLAGS  = -std=c23 -Wall
SRC_DIR := src
NAME 	:= main
INC_DIR := include
SRC_DIR := src
SRCS    = $(wildcard $(SRC_DIR)/*.c)

DEBUG_FLAGS   := -g -O0
RELEASE_FLAGS := -O2 -DNDEBUG

DEBUG_DIR 	:= target/debug
RELEASE_DIR := target/release

MODE ?= debug

ifeq ($(MODE),release)
  BUILD_DIR := $(RELEASE_DIR)
  CFLAGS += $(CFLAGS_RELEASE)
else
  BUILD_DIR := $(DEBUG_DIR)
  CFLAGS += $(CFLAGS_DEBUG)
endif

TARGET  = $(BUILD_DIR)/$(NAME)
OBJECTS := $(SRCS:$(SRC_DIR)/%.c=$(BUILD_DIR)/%.o)

# Link the executable
$(TARGET): $(OBJECTS)
	@mkdir -p $(BUILD_DIR)
	$(CC) $(OBJECTS) -o $(TARGET)

# Compile source files to object files
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

all: $(TARGET)

run: $(TARGET)
	@./$(TARGET)

clean:
	rm -rf $(DEBUG_DIR)/$(NAME)
	rm -rf $(RELEASE_DIR)/$(NAME)

release:
	@$(MAKE) MODE=release

run-release:
	@$(MAKE) MODE=release run

clean-release:
	rm -rf $(RELEASE_DIR)/$(NAME)

clean-debug:
	rm -rf $(DEBUG_DIR)/$(NAME)

.PHONY: run clean
