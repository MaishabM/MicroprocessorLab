data segment
    num1 dw 4567h,2345h
    num2 dw 4111h
    quo dw 2 dup(0)
    rem dw 1 dup(0)
    data ends
code segment
    assume: cs:code,ds:data
    start: mov ax,data
    mov ds,ax
    
    mov ax,num1
    mov dx,num1+2 
    cwd    ;convert word to double word AX '-' thakle DX ffffh hobe
    idiv num2
    
    mov quo,ax
    mov rem,dx
    
    mov ax,4ch
    int 21h
    code ends
end start