data segment
    num1 dw 0001h,0011h
    num2 dw 0ffffh,0ffffh
    sum dw 4 dup(0)
    data ends
code segment
    assume: cs:code,ds:data
    start: mov ax,data
    mov ds,ax
    
    mov ax,num1
    add ax,num2
    
    mov sum,ax
    
    mov ax,num1+2
    adc ax,num2+2
    jnc exit
    
    mov sum+4, 01h
    
exit:
    mov sum+2,ax
    
    mov ax,4ch
    int 21h
    code ends
end start