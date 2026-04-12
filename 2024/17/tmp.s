# 0 "part2.s"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 0 "<command-line>" 2
# 1 "part2.s"
# 14 "part2.s"
.section .rodata
answer: .asciz "%ld\n"
pgm_code: .byte 2,4,1,1,7,5,0,3,4,3,1,6,5,5,3,0
.set pgm_len, (. - pgm_code)

.section .text
.global main
main:
        mov $0x3ba98ba, %r13 # first value based on test runs, see table at bottom
        mov $0, %r12
        jmp start_pgm

increment_start_a:
        add $0x10000000, %r13 # step value based on test runs, see table at bottom
        mov $0, %r12

start_pgm:
        mov %r13, %r15
        mov $0, %r9
        mov $0, %r10

 # Program:
# 2,4, bst A
# 1,1, bxl 1
# 7,5, cdv B
# 0,3, adv 3
# 4,_, bxc
# 1,6, bxl 6
# 5,5, out B
# 3,0 jnz 0
continue:
        mov %r15, %r9 # bst A B = A & 7
        and $7, %r9
        xor $1, %r9 # bxl 1 B = B ^ 1
        mov %r15, %r10 # cdv B C = A >> B
        mov %r9, %rcx
        shr %cl, %r10
        shr $3, %r15 # adv 3 A = A >> 3
        xor %r10, %r9 # bxc B = B ^ C
        xor $6, %r9 # bxl 6 B = B ^ 6
        mov %r9, %r11 # out B
        and $7, %r11

        # --- Is last output digit correct? ---
        lea pgm_code(%rip), %rcx
        add %r12, %rcx
        movb (%rcx), %al
        and $0xff, %rax
        cmp %r11, %rax
        jne increment_start_a

        # --- Are all output digits correct? ---
        add $1, %r12
        cmp $pgm_len, %r12
        jne continue

        cmp $0, %r15 # jnz 0
        jne increment_start_a

        # --- Print answer ---
        lea answer(%rip), %rdi
        mov %r13, %rsi
        call printf

        mov $60, %rax # $60 = exit()
        mov $0, %rdi # error code
        syscall

        # correct digits: hex dec
        # 5: 0x98ba 39098
        # 6: 0x3a98ba 3840186
        # 7: 0x3e98ba 4102330
        # 8: 0x2ba98ba 45783226
        # 9: 0x3ba98ba 62560442
        # 10: 0x23ba98ba 599431354
        # 11: 0x8a3ba98ba 37106653370
        # 12: 0x17c3ba98ba 102068033722
        # 13: 0x758a3ba98ba 8077285431482
        # 14: 0x2168a3ba98ba 36733307230394
        # 15: 0x2168a3ba98ba 36733307230394
        # 16: 0xe168a3ba98ba 247839539763386
