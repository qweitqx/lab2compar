.syntax unified
.cpu cortex-m4
.thumb

.global lab2

lab2:
    push {lr}

    mov r1, #7
    mov r2, #3
    mov r3, #4

    and r4, r1, r2
    lsr r4, r4, #1

    mov r5, #1
factorial_loop:
    cmp r3, #1
    ble end_factorial
    mul r5, r5, r3
    sub r3, r3, #1
    b factorial_loop
end_factorial:

    add r0, r4, r5

    pop {pc}
