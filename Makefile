# Compiler
CC = g++
CFLAGS = -Wall -Wextra -std=c++17 -g

# Directories
SRCDIR = src
INCDIR = include
OBJDIR = obj

# Files
SOURCES = $(wildcard $(SRCDIR)/*.cpp) glad.c
OBJECTS = $(SOURCES:.cpp=.o)
TARGET = main.exe

# Libraries
LIBS = -lglfw3 -lopengl32 -lgdi32 -luser32 -lkernel32

# Include paths
INCLUDES = -I$(INCDIR)

# Default target
all: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $@ $(LIBS)

%.o: %.cpp
	$(CC) $(CFLAGS) $(INCLUDES) -c $< -o $@

glad.o: glad.c
	$(CC) $(CFLAGS) $(INCLUDES) -c $< -o $@

clean:
	rm -f $(OBJECTS) $(TARGET)

.PHONY: all clean