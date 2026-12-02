; MASM 32-bit integer calculator
; Requires the Irvine32 library.

INCLUDE Irvine32.inc

.data
menuText        BYTE "Choose an operation: 1=Add, 2=Subtract, 3=Multiply, 4=Divide", 0
firstPrompt     BYTE "Enter the first integer: ", 0
secondPrompt    BYTE "Enter the second integer: ", 0
resultText      BYTE "Result: ", 0
quotientText    BYTE "Quotient: ", 0
remainderText   BYTE "Remainder: ", 0
divideZeroText  BYTE "Error: cannot divide by zero.", 0
invalidText     BYTE "Invalid operation.", 0

operation       DWORD ?
firstNumber     SDWORD ?
secondNumber    SDWORD ?
quotient        SDWORD ?
remainder       SDWORD ?

.code
main PROC
    ; Ask the user to choose an operation.
    mov edx, OFFSET menuText
    call WriteString
    call Crlf
    call ReadInt
    mov operation, eax

    ; Read the two integers.
    mov edx, OFFSET firstPrompt
    call WriteString
    call ReadInt
    mov firstNumber, eax

    mov edx, OFFSET secondPrompt
    call WriteString
    call ReadInt
    mov secondNumber, eax

    ; Select and perform the operation.
    mov eax, operation
    cmp eax, 1
    je DoAddition
    cmp eax, 2
    je DoSubtraction
    cmp eax, 3
    je DoMultiplication
    cmp eax, 4
    je DoDivision
    jmp InvalidOperation

DoAddition:
    mov eax, firstNumber
    add eax, secondNumber
    mov edx, OFFSET resultText
    call WriteString
    call WriteInt
    call Crlf
    jmp ProgramDone

DoSubtraction:
    mov eax, firstNumber
    sub eax, secondNumber
    mov edx, OFFSET resultText
    call WriteString
    call WriteInt
    call Crlf
    jmp ProgramDone

DoMultiplication:
    mov eax, firstNumber
    imul eax, secondNumber
    mov edx, OFFSET resultText
    call WriteString
    call WriteInt
    call Crlf
    jmp ProgramDone

DoDivision:
    cmp secondNumber, 0
    je DivisionByZero

    mov eax, firstNumber
    cdq
    mov ebx, secondNumber
    idiv ebx
    mov quotient, eax
    mov remainder, edx

    mov edx, OFFSET quotientText
    call WriteString
    mov eax, quotient
    call WriteInt
    call Crlf

    mov edx, OFFSET remainderText
    call WriteString
    mov eax, remainder
    call WriteInt
    call Crlf
    jmp ProgramDone

DivisionByZero:
    mov edx, OFFSET divideZeroText
    call WriteString
    call Crlf
    jmp ProgramDone

InvalidOperation:
    mov edx, OFFSET invalidText
    call WriteString
    call Crlf

ProgramDone:
    exit
main ENDP

END main
