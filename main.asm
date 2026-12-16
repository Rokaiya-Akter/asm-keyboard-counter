; Lab 6 - Rokaiya Akter
; Counts how many times the A key is pressed.
; Input continues until Q is pressed.
; Then a number N is read, and the answer is printed N times.

INCLUDE Irvine32.inc

.data
promptMsg BYTE "Press any keys (A is counted, Q = stop): ", 0
askMsg    BYTE "How many times to print the answer? ", 0
msg1      BYTE "Keyboard Key pressed ", 0
msg2      BYTE " times", 0
count     DWORD 0

.code
main PROC
    mov  edx, OFFSET promptMsg
    call WriteString

readLoop:
    call ReadChar            ; wait for a key, character returned in AL
    call WriteChar           ; show the key on the screen
    and  al, 0DFh            ; convert to upper case (a -> A, q -> Q)
    cmp  al, 'Q'
    je   inputDone           ; Q pressed -> stop reading
    cmp  al, 'A'
    jne  readLoop            ; not A -> read next key
    inc  count               ; A pressed -> count it
    jmp  readLoop

inputDone:
    call Crlf
    mov  edx, OFFSET askMsg
    call WriteString
    call ReadDec             ; unsigned number in EAX
    mov  ecx, eax            ; loop counter
    cmp  ecx, 0
    je   finish              ; 0 -> print nothing

printLoop:
    mov  edx, OFFSET msg1
    call WriteString
    mov  eax, count
    call WriteDec
    mov  edx, OFFSET msg2
    call WriteString
    call Crlf
    loop printLoop

finish:
    call WaitMsg             ; "Press any key to continue..."
    exit
main ENDP
END main