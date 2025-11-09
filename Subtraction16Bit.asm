data segment
    num dw 0123h,0045h
    diff dw 0
    data ends
code segment
    assume: cs:code,ds:data
    start: mov ax,data
    mov ds,ax
    
    mov ax,num
    sbb ax,num+2

    mov diff,ax
    
    mov ax,4ch
    int 21h
    code ends
end start