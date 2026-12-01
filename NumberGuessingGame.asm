%include "io.inc"

section .text
global main
main:
    mov ebp, esp  ;; For correct debugging

    ;; Intro message
    PRINT_STRING introMsg
    NEWLINE

    mov ecx, 7              ;; attempt counter
    mov eax, 0              ;; user guess

game_loop:
    cmp ecx, 0
    je out_of_tries         ;; no attempts left → lose

    PRINT_STRING attemptMsg
    GET_DEC 4, eax          ;; read guess
    GET_CHAR edx            ;; clear leftover newline
    NEWLINE

    cmp eax, [secretNum]
    je correct_guess        ;; guess == secret
    jl too_low              ;; guess < secret
    jg too_high             ;; guess > secret

too_low:
    PRINT_STRING lowMsg
    NEWLINE
    dec ecx
    jmp game_loop

too_high:
    PRINT_STRING highMsg
    NEWLINE
    dec ecx
    jmp game_loop

correct_guess:
    PRINT_STRING correctMsg
    NEWLINE
    jmp exit

out_of_tries:
    PRINT_STRING outMsg
    PRINT_DEC 4, [secretNum]
    NEWLINE

exit:
    xor eax, eax
    ret

section .data
introMsg db "Guess the secret number (1-99). You have 7 tries!", 0
attemptMsg db "Enter your guess: ", 0
lowMsg db "Higher", 0
highMsg db "Lower", 0
correctMsg db "Correct! You guessed it!", 0
outMsg db "Out of tries! The number was: ", 0

secretNum dd 47
