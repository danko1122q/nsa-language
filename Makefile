CXX      := g++
CXXFLAGS := -std=c++14 -Wall -Wextra -O2 -Iinclude
LDFLAGS  :=

SRC_LIB  := src/nsa_lexer.cpp src/nsa_compiler.cpp src/nsa_vm.cpp
SRC_MAIN := src/main.cpp
OBJ_LIB  := $(SRC_LIB:.cpp=.o)
OBJ_MAIN := $(SRC_MAIN:.cpp=.o)

TARGET   := nsa

.PHONY: all clean install

all: $(TARGET)

$(TARGET): $(OBJ_LIB) $(OBJ_MAIN)
	$(CXX) $(LDFLAGS) -o $@ $^

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c -o $@ $<

clean:
	rm -f $(OBJ_LIB) $(OBJ_MAIN) $(TARGET)

install: $(TARGET)
	cp $(TARGET) /usr/local/bin/$(TARGET)
