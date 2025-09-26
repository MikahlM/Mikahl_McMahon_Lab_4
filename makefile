# Makefile

CC = gcc
CFLAGS = -Wall -Wextra -std=c11
OBJ = main.o isOdd.o
TARGET = isOddApp

all: $(TARGET)

$(TARGET): $(OBJ)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJ)

main.o: main.c isOdd.h
	$(CC) $(CFLAGS) -c main.c

isOdd.o: isOdd.c isOdd.h
	$(CC) $(CFLAGS) -c isOdd.c

clean:
	rm -f $(OBJ) $(TARGET)