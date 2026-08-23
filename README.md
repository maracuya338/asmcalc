# asmcalc
это простой калькулятор написаный на GNU Assembler который умеет только складывать

---

что бы собрать этот калькулятор вам нужен:
1. linux, потому что он написан на Ассемблере для линукс и не скомпилируется ни на винде ни на маке
2. binutils
3. base-devel

что бы это все установить введите эти команды:
ubuntu/debian
'''bash
sudo apt install binutils base-devel
'''
arch
'''bash
sudo pacman -S --needed binutils base-devel
'''

затем в директории проекта пишите:
'''bash
make
'''
а потом:
'''bash
make run
'''
и все
