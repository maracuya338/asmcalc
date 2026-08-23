	.file "calculator.s"
	
	.bss
	.lcomm num1 64
	.lcomm num2 64
	.lcomm out_buf 64

	.data
str:
	.ascii "Введите первое число:\n"
	.set str_len, . - str

str2:
	.ascii "Введите второе число:\n"
	.set str2_len, . - str2

result:
	.ascii "Результат:\n"
	.set result_len, . - result

new_line:
	.string "\n"

	.text
	.global _start

_start:
	// --- первое число ---
	mov $1, %rax
	mov $1, %rdi
	mov $str, %rsi
	mov $str_len, %rdx
	syscall

	mov $0, %rax
	mov $0, %rdi
	mov $num1, %rsi
	mov $64, %rdx
	syscall
	
	movq $num1, %rsi
	call atoi
	mov %rax, %r9

	// --- второе число ---
	mov $1, %rax
	mov $1, %rdi
	mov $str2, %rsi
	mov $str2_len, %rdx
	syscall

	mov $0, %rax
	mov $0, %rdi
	mov $num2, %rsi
	mov $64, %rdx
	syscall

	movq $num2, %rsi
	call atoi
	mov %rax, %r10

	// --- выполнение действий с числами ---
	mov %r9, %rax
	addq %r10, %rax ; // %rax = num1 + num2

	mov %rax, %rdi
	movq $out_buf, %rsi
	call itoa

	// --- вывод числа ---
	mov $1, %rax
	mov $1, %rdi
	mov $result, %rsi
	mov $result_len, %rdx
	syscall

	mov $1, %rax
	mov $1, %rdi
	movq $out_buf, %rsi
	syscall

	// --- перевод строки ---
	mov $1, %rax
	mov $1, %rdi
	mov $new_line, %rsi
	mov $1, %rdx
	syscall

	// --- выход ---
	mov $60, %rax
	mov $0, %rdi
	syscall

/* 
||подпрограмма atoi (ascii to int)
||вход: %rsi = адресс строки
||выход: %rax = полученное число
*/
atoi:
	xorq %rax, %rax
.atoi_loop:
	movzbq (%rsi), %rcx
	cmpb $10, %cl
	je .atoi_done
	cmpb $0, %cl
	je .atoi_done
	cmpb $'0', %cl
	jb .atoi_done
	cmpb $'9', %cl
	ja .atoi_done

	subb $'0', %cl
	imulq $10, %rax, %rax
	addq %rcx, %rax
	incq %rsi
	jmp .atoi_loop
.atoi_done:
	ret

/*
|| подпрограмма itoa (int to ascii)
|| вход: %rdi = число, %rsi = аддрес буфера
|| выход: %rdx = длина полученной строки
*/
itoa:
	mov %rdi, %rax
	mov	$10, %rbx
	mov $0, %rcx

	// --- если число = 0 - обрабатываем отдельно ---
	testq %rax, %rax
	jnz .itoa_loop
	movb $'0', (%rsi)
	movq $1, %rdx
	ret

.itoa_loop:
	testq %rax, %rax
	jz .itoa_reverse
	xorq %rdx, %rdx
	divq %rbx
	addb $'0', %dl
	pushq %rdx
	incq %rcx
	jmp .itoa_loop

.itoa_reverse:
	mov %rcx, %r8
	mov %rsi, %rdi

.pop_loop:
	popq %rax
	movb %al, (%rdi)
	incq %rdi
	loop .pop_loop

	movq %r8, %rdx
	ret
