CC       ?= gcc
CFLAGS   = -std=c11 -Wall -Wextra -MMD -MP
CXX      ?= g++
CXXFLAGS = -std=c++17 -Wall -Wextra -MMD -MP
CPPFLAGS = -I./inc
LDLIBS   = -lglfw3 -lm -ldl -lpthread -lX11
LDFLAGS  = -Llib

ifdef RELEASE
  OPT = -O2 -DNDEBUG
else
  OPT = -g -O0
endif
CFLAGS += $(OPT)
CXXFLAGS += $(OPT)

SRC_DIR = src
BUILD_DIR = build
BIN_DIR = bin
TARGET = snake

CPP_SOURCES = $(shell find $(SRC_DIR) -name '*.cpp')
C_SOURCES   = $(shell find $(SRC_DIR) -name '*.c')
OBJECTS = $(CPP_SOURCES:$(SRC_DIR)/%.cpp=$(BUILD_DIR)/%.cpp.o) \
          $(C_SOURCES:$(SRC_DIR)/%.c=$(BUILD_DIR)/%.c.o)
DEPS = $(OBJECTS:.o=.d)

.PHONY: all clean run
all: $(BIN_DIR)/$(TARGET)
run: all
	./$(BIN_DIR)/$(TARGET)

$(BIN_DIR)/$(TARGET): $(OBJECTS) | $(BIN_DIR)
	$(CXX) $(LDFLAGS) $^ -o $@ $(LDLIBS)

$(BUILD_DIR)/%.cpp.o: $(SRC_DIR)/%.cpp Makefile
	@mkdir -p $(@D)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -c $< -o $@

$(BUILD_DIR)/%.c.o: $(SRC_DIR)/%.c Makefile
	@mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) -c $< -o $@

$(BIN_DIR):
	mkdir -p $@

-include $(DEPS)

clean:
	rm -rf $(BUILD_DIR) $(BIN_DIR)