DATA SEGMENT
    NUM1 DW 000FH
    NUM2 DW 000AH
    GCD DW 0H
    DATA ENDS
CODE SEGMENT
    ASSUME: CS:CODE, DS:DATA
    START: MOV AX, DATA
    MOV DS,AX
            
    MOV AX,NUM1
    MOV BX,NUM2
    
Find:
    CMP BX,0H
    JE Exit
    
    MOV DX,0H
    DIV BX
    MOV AX,BX
    MOV BX,DX
    JMP Find
    
Exit:
    MOV GCD,AX
    MOV AH,4CH
    INT 21H
    CODE ENDS
END START
    
    