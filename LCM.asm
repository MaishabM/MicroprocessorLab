DATA SEGMENT
    NUM DW 05H
    MULTI DW 04H
    LCM DW ?
    DATA ENDS

CODE SEGMENT
    ASSUME: CS:CODE, DS:DATA
    START: MOV AX,DATA
    MOV DS,AX 
    
    MOV AX,NUM
    MOV BX,MULTI
    MOV CX,AX
    
MULTILOOP:
    XOR DX,DX   
    MOV AX,CX
    DIV BX
    CMP DX,0H
    JE EXIT
    ADD CX,NUM 
    JMP MULTILOOP
    
EXIT:
    MOV LCM,CX 
    
    MOV AH,4CH
    INT 21H
    CODE ENDS
END START
    
    
    
    