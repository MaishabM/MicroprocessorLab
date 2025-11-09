DATA SEGMENT
    MSG1 DB 'Enter 1 for Celsius to Fahrenheit, 2 for Fahrenheit to Celsius: $'
    MSG2 DB 10,13,'Enter the temperature value: $'
    MSG3 DB 10,13,'Result: $'
    TEMP DW ?
    CHOICE DB ?
DATA ENDS

CODE SEGMENT
ASSUME CS:CODE, DS:DATA

START:
    MOV AX, DATA
    MOV DS, AX

    ; Ask user for choice
    LEA DX, MSG1
    MOV AH, 09H
    INT 21H
    MOV AH, 01H
    INT 21H
    SUB AL, '0'      ; Convert ASCII to number
    MOV CHOICE, AL

    ; Ask user for temperature input
    LEA DX, MSG2
    MOV AH, 09H
    INT 21H
    MOV AH, 01H
    INT 21H
    SUB AL,'0'      ; Convert ASCII to number
    MOV TEMP, AX

    ; Check choice
    MOV AL, CHOICE
    CMP AL, 1
    JE CEL_TO_FAH
    CMP AL, 2
    JE FAH_TO_CEL
    JMP EXIT

CEL_TO_FAH:
    ; Fahrenheit = (Celsius * 9 / 5) + 32
    MOV AX, TEMP
    MOV BX, 9
    MUL BX           ; AX = TEMP*9
    MOV BX, 5
    DIV BX           ; AX = (TEMP*9)/5
    ADD AX, 32       ; AX = ((TEMP*9)/5)+32
    JMP PRINT_RESULT

FAH_TO_CEL:
    ; Celsius = (Fahrenheit - 32) * 5 / 9
    MOV AX, TEMP
    SUB AX, 32       ; AX = TEMP-32
    MOV BX, 5
    MUL BX           ; AX = (TEMP-32)*5
    MOV BX, 9
    DIV BX           ; AX = ((TEMP-32)*5)/9
    JMP PRINT_RESULT

PRINT_RESULT:
    LEA DX, MSG3
    MOV AH, 09H
    INT 21H
    ; Print result as number (simple, assuming 0-9)
    ADD AX, '0'
    MOV DL, AL
    MOV AH, 02H
    INT 21H

EXIT:
    MOV AH, 4CH
    INT 21H
    CODE ENDS
END START