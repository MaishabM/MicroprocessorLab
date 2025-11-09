DATA SEGMENT
    ARRAY DW 1234H, 0F234H
    SUM DW 2DUP(0)
    DATA ENDS

CODE SEGMENT
    ASSUME CS: CODE, DS: DATA
    START: MOV AX, DATA
           MOV DS, AX
           MOV AX, ARRAY
           MOV BX, 0H
           ADD AX, ARRAY+2
           INC BX
           JMP DOWN
    
    
    DOWN: MOV SUM, AX
          MOV SUM+2, BX
          MOV AH, 4CH
          INT 21H
          CODE ENDS
END START