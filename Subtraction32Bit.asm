data segment
    num1 dw 2345h,0ffffh
    num2 dw 1111h,1111h
    diff dw 2 dup(0)  
    data ends
code segment
    assume: cs:code,ds:data
    start: mov ax,data
    mov ds,ax
    
    mov ax,num1
    sub ax,num2  
    mov diff,ax
    
    mov ax,num1+2
    sbb ax,num2+2
    mov diff+2,ax
    
    mov ax,4ch
    int 21h
    code ends
end start