global main
extern strcmp, snprintf, fopen, fprintf, fclose, system

section .rodata
program db "global main%1$cextern strcmp, snprintf, fopen, fprintf, fclose, system%1$c%1$csection .rodata%1$cprogram db %2$c%4$s%2$c, 0%1$cbaseMacro db __?FILE?__, 0%1$cbaseFile db %2$cSully.s%2$c, 0%1$cnewFile db %2$cSully_%3$cd.s%2$c, 0%1$cfMode db %2$cw%2$c, 0%1$ccompCmd db %2$cnasm -f elf64 Sully_%3$c1$d.s && cc Sully_%3$c1$d.o -o Sully_%3$c1$d && rm Sully_%3$c1$d.o%2$c, 0%1$cexecCmd db %2$c./Sully_%3$cd%2$c, 0%1$c%1$csection .bss%1$cscratch db 100 dup(?)%1$c%1$csection .text%1$cmain:%1$c;; Variable comptador%1$cmov rbx, %6$d%1$c%1$c;; strcmp de fitxer base%1$cxor eax, eax%1$clea rdi, [rel baseMacro]%1$clea rsi, [rel baseFile]%1$ccall strcmp wrt ..plt%1$c%1$c;; Si el fitxer compilat és l'original no decrementem.%1$cje _notbase%1$cdec rbx%1$c%1$c_notbase:%1$cxor rax, rax%1$c%1$c;; Si rbx <= 0, sortim.%1$ccmp rbx, 0%1$cjl _ret%1$c%1$c;; snprintf per crear el nom del fitxer per a open%1$clea rdi, [rel scratch]%1$cmov rsi, 100%1$clea rdx, [rel newFile]%1$cmov rcx, rbx%1$cpush rbp%1$ccall snprintf wrt ..plt%1$cpop rbp%1$cxor rax, rax%1$c%1$c;; open amb el nom del fitxer creat. desem punter a l'stack.%1$clea rdi, [rel scratch]%1$clea rsi, [rel fMode]%1$cpush rbp%1$ccall fopen wrt ..plt%1$cpop rbp%1$cpush rax%1$c%1$c;; fprintf per a escriure  al fitxer%1$cmov rdi, rax %1$cxor rax, rax%1$clea rsi, [rel program]%1$cmov rdx, 10%1$cmov rcx, 34%1$cmov r8, 37%1$clea r9, [rel program]%1$cpush rbx%1$cpush rbp%1$ccall fprintf wrt ..plt%1$cpop rbp%1$cpop rbx%1$cxor rax, rax%1$c%1$c;; Recuperem el fitxer de l'stack i el tanquem%1$cpop rdi%1$cxor eax, eax%1$cpush rbp%1$ccall fclose wrt ..plt%1$cpop rbp%1$cxor rax, rax%1$c%1$c;; snprintf per crear la comanda compiladora%1$clea rdi, [rel scratch]%1$cmov rsi, 100%1$clea rdx, [rel compCmd]%1$cmov rcx, rbx%1$cpush rbp%1$ccall snprintf wrt ..plt%1$cpop rbp%1$cxor rax, rax%1$c%1$c;; crida a system per executar-la. cal guardar rbp.%1$clea rdi, [rel scratch]%1$cpush rbp%1$cmov rbp, rsp%1$ccall system wrt ..plt%1$cpop rbp%1$cxor rax, rax%1$c%1$c;; snprintf per crear la comanda executora%1$clea rdi, [rel scratch]%1$cmov rsi, 100%1$clea rdx, [rel execCmd]%1$cmov rcx, rbx%1$cpush rbp%1$ccall snprintf wrt ..plt%1$cpop rbp%1$cxor rax, rax%1$c%1$c;; crida a system per executar-la. cal guardar rbp.%1$clea rdi, [rel scratch]%1$cpush rbp%1$cmov rbp, rsp%1$ccall system wrt ..plt%1$cpop rbp%1$cxor rax, rax%1$c%1$c_ret:%1$cret%1$c", 0
baseMacro db __?FILE?__, 0
baseFile db "Sully.s", 0
newFile db "Sully_%d.s", 0
fMode db "w", 0
compCmd db "nasm -f elf64 Sully_%1$d.s && cc Sully_%1$d.o -o Sully_%1$d && rm Sully_%1$d.o", 0
execCmd db "./Sully_%d", 0

section .bss
scratch db 100 dup(?)

section .text
main:
;; Variable comptador
mov rbx, 5

;; strcmp de fitxer base
xor eax, eax
lea rdi, [rel baseMacro]
lea rsi, [rel baseFile]
call strcmp wrt ..plt

;; Si el fitxer compilat és l'original no decrementem.
je _notbase
dec rbx

_notbase:
xor rax, rax

;; Si rbx <= 0, sortim.
cmp rbx, 0
jl _ret

;; snprintf per crear el nom del fitxer per a open
lea rdi, [rel scratch]
mov rsi, 100
lea rdx, [rel newFile]
mov rcx, rbx
push rbp
call snprintf wrt ..plt
pop rbp
xor rax, rax

;; open amb el nom del fitxer creat. desem punter a l'stack.
lea rdi, [rel scratch]
lea rsi, [rel fMode]
push rbp
call fopen wrt ..plt
pop rbp
push rax

;; fprintf per a escriure  al fitxer
mov rdi, rax 
xor rax, rax
lea rsi, [rel program]
mov rdx, 10
mov rcx, 34
mov r8, 37
lea r9, [rel program]
push rbx
push rbp
call fprintf wrt ..plt
pop rbp
pop rbx
xor rax, rax

;; Recuperem el fitxer de l'stack i el tanquem
pop rdi
xor eax, eax
push rbp
call fclose wrt ..plt
pop rbp
xor rax, rax

;; snprintf per crear la comanda compiladora
lea rdi, [rel scratch]
mov rsi, 100
lea rdx, [rel compCmd]
mov rcx, rbx
push rbp
call snprintf wrt ..plt
pop rbp
xor rax, rax

;; crida a system per executar-la. cal guardar rbp.
lea rdi, [rel scratch]
push rbp
mov rbp, rsp
call system wrt ..plt
pop rbp
xor rax, rax

;; snprintf per crear la comanda executora
lea rdi, [rel scratch]
mov rsi, 100
lea rdx, [rel execCmd]
mov rcx, rbx
push rbp
call snprintf wrt ..plt
pop rbp
xor rax, rax

;; crida a system per executar-la. cal guardar rbp.
lea rdi, [rel scratch]
push rbp
mov rbp, rsp
call system wrt ..plt
pop rbp
xor rax, rax

_ret:
ret
