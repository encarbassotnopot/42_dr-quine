extern fopen, fprintf, fclose

%define PROGRAM "extern fopen, fprintf, fclose%1$c%1$c%3$cdefine PROGRAM %2$c%4$s%2$c, 0%1$c%3$cdefine FNAME %2$cGrace_kid.s%2$c, 0%1$c%3$cmacro macro 0%1$cglobal main%1$csection .rodata%1$cprogram db PROGRAM%1$cfname db FNAME%1$cfmode db %2$cw%2$c%1$c%1$csection .text%1$c;; Una desGracea%1$cmain:%1$cxor eax, eax%1$clea rdi, [rel fname]%1$clea rsi, [rel fmode]%1$cpush rbp%1$ccall fopen wrt ..plt%1$cpop rbp%1$c%1$cpush rax%1$cmov rdi, rax %1$cxor eax, eax%1$clea rsi, [rel program]%1$cmov rdx, 10%1$cmov rcx, 34%1$cmov r8, 37%1$clea r9, [rel program]%1$ccall fprintf wrt ..plt%1$c%1$cpop rdi%1$cxor eax, eax%1$cpush rbp%1$ccall fclose wrt ..plt%1$cpop rbp%1$c%1$cxor eax, eax%1$cret%1$c%3$cendmacro%1$c%1$cmacro", 0
%define FNAME "Grace_kid.s", 0
%macro macro 0
global main
section .rodata
program db PROGRAM
fname db FNAME
fmode db "w"

section .text
;; Una desGracea
main:
xor eax, eax
lea rdi, [rel fname]
lea rsi, [rel fmode]
push rbp
call fopen wrt ..plt
pop rbp

push rax
mov rdi, rax 
xor eax, eax
lea rsi, [rel program]
mov rdx, 10
mov rcx, 34
mov r8, 37
lea r9, [rel program]
call fprintf wrt ..plt

pop rdi
xor eax, eax
push rbp
call fclose wrt ..plt
pop rbp

xor eax, eax
ret
%endmacro

macro