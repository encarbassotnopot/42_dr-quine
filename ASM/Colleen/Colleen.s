global main
extern printf

section .rodata
program db "global main%1$cextern printf%1$c%1$csection .rodata%1$cprogram db %2$c%3$s%2$c, 0%1$c%1$csection .text%1$c%1$c;; Quins colleens.%1$cprint:%1$cxor eax, eax%1$clea rdi, [rel program]%1$cmov rsi, 10%1$cmov rdx, 34%1$clea rcx, [rel program]%1$cpush rbp%1$ccall printf wrt ..plt%1$cpop rbp%1$cxor eax, eax%1$cret%1$c%1$cmain:%1$c;; Un atre comentari.%1$cjmp print", 0

section .text

;; Quins colleens.
print:
xor eax, eax
lea rdi, [rel program]
mov rsi, 10
mov rdx, 34
lea rcx, [rel program]
push rbp
call printf wrt ..plt
pop rbp
xor eax, eax
ret

main:
;; Un atre comentari.
jmp print