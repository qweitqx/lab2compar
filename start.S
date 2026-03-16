.syntax unified
.cpu cortex-m4
//.fpu softvfp
.thumb
// Global memory locations.
.global vtable
.global _hard_reset
/*
* vector table
*/
.type vtable, %object
.type _hard_reset, %function
vtable:
    .word __stack_start
    .word _hard_reset + 1
.size vtable, . - vtable
_hard_reset:
// initialize stack here
// if not initialized yet
    bl lab2
_loop: b _loop
.size _hard_reset, . - _hard_reset
