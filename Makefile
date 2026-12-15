CC      = gcc
CFLAGS  = -std=c23 -Wall
SRC_DIR := src
NAME 	:= main
INC_DIR := include
SRC_DIR := src
SRCS    = $(wildcard $(SRC_DIR)/*.c)

DEBUG_FLAGS   := -g -O0
RELEASE_FLAGS := -O2 -DNDEBUG

MODE ?= debug

ifeq ($(MODE),release)
  BUILD_DIR := target/release
  CFLAGS += $(CFLAGS_RELEASE)
else
  BUILD_DIR := target/debug
  CFLAGS += $(CFLAGS_DEBUG)
endif

TARGET  = $(BUILD_DIR)/$(NAME)
OBJECTS := $(SRCS:$(SRC_DIR)/%.c=$(OBJ_DIR)/%.o)

# Link the executable
$(TARGET): $(OBJECTS)
	@mkdir -p $(BUILD_DIR)
	$(CC) $(OBJECTS) -o $(TARGET)

# # Compile source files to object files
# $(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
# 	@mkdir -p $(BUILD_DIR)
# 	$(CC) $(CFLAGS) -c $< -o $@

all: $(TARGET)

run: $(TARGET)
	./$(TARGET)

clean:
	rm -rf $(TARGET)

release:
	@$(MAKE) MODE=release

run-release:
	@$(MAKE) MODE=release run

.PHONY: run clean
