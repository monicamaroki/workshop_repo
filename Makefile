all: program

program: outputs/main.o outputs/stats.o
	gcc outputs/main.o  outputs/stats.o -o outputs/program

main.o: src/main.c src/stats.h
	gcc -c src/main.c -o outputs/main.o

stats.o: src/stats.c src/stats.o
	gcc -c src/stats.c -o outputs/stats.o