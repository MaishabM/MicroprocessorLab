data segment
    num dw 1234h,0fffh
    prod dw 2 dup(0)
    data ends
code segment
    assume: cs:code,ds:data
    start: mov ax,data
    mov ds,ax
    
    mov ax,num
    mov bx,num+2
    imul bx
    
    mov prod,ax
    mov prod+2,dx
    
    mov ax,4ch
    int 21h
    code ends
end start