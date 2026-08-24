# asmcalc
это простой калькулятор написаный на GNU Assembler который умеет только складывать

---

что бы собрать этот калькулятор вам нужен:
1. linux, потому что он написан на Ассемблере для линукс и не скомпилируется ни на винде ни на маке
2. binutils
3. base-devel
4. gcc

что бы это все установить введите эти команды:
ubuntu/debian
```bash
sudo apt install binutils base-devel gcc
```
arch linux
```bash
sudo pacman -S --needed binutils base-devel gcc
```

затем в директории проекта пишите:
```bash
make
```
а потом:
```bash
make run
```
и все

если вы на windows то просто соберите это через wsl 
а если у вас только mac то запустите виртуалку с linux но если у вас есть комп или ноут с windows или linux то лучше использовать его
