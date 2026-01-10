data segment
    num dw 1234h,1111h
    data ends
code segment
    assume cs:code, ds:data
    start: mov ax,data
           mov ds,ax
    
    mov cx,num
    mov dx,num+2
    add cx,dx
    
    mov [0300h],cx
    
    mov ah,4ch
    int 21h
    code ends
end start