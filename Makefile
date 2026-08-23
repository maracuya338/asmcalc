CC = as
LINK = ld

once: calculator.s
	$(CC) -o calculator.o calculator.s
	$(LINK) calculator.o -o calculator

dump: calculator.o
	objdump -d calculator.o

run: calculator
	./calculator
