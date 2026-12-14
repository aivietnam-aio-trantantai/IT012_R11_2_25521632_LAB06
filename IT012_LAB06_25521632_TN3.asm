.data
aqi:    .word 62, 58, 55, 52, 50, 57, 78, 112, 135, 128, 195, 92
        .word 85, 80, 83, 95, 118, 152, 168, 155, 131, 108, 88, 70
cnt:    .word 0, 0, 0, 0, 0, 0
n1:     .asciiz "Tot"
n2:     .asciiz "Trung binh"
n3:     .asciiz "Kem"
n4:     .asciiz "Xau"
n5:     .asciiz "Rat xau"
n6:     .asciiz "Nguy hai"
colon:  .asciiz ": "
hrs:    .asciiz " gio\n"
mbad:   .asciiz "Tu muc Kem tro len: "
m1:     .asciiz "Cao nhat: "
m2:     .asciiz " luc "
        .align 2
names:  .word n1, n2, n3, n4, n5, n6

.text
.globl main
main:
    li   $s0, 111
    li   $s1, 222
    la   $a0, aqi
    li   $a1, 24
    la   $a2, cnt
    jal  day_report
    add  $s2, $v0, $zero
    la   $a0, cnt
    jal  print_counts
    li   $v0, 4
    la   $a0, mbad
    syscall
    li   $v0, 1
    add  $a0, $s2, $zero
    syscall
    li   $v0, 4
    la   $a0, hrs
    syscall
    la   $a0, aqi
    li   $a1, 24
    jal  max_hour
    add  $s3, $v0, $zero
    add  $s4, $v1, $zero
    li   $v0, 4
    la   $a0, m1
    syscall
    li   $v0, 1
    add  $a0, $s3, $zero
    syscall
    li   $v0, 4
    la   $a0, m2
    syscall
    li   $v0, 1
    add  $a0, $s4, $zero
    syscall
    li   $v0, 4
    la   $a0, hrs
    syscall
    li   $v0, 10
    syscall

day_report:
    addi $sp, $sp, -24
    sw   $s0, 0($sp)
    sw   $s1, 4($sp)
    sw   $s2, 8($sp)
    sw   $s3, 12($sp)
    sw   $s4, 16($sp)
    sw   $ra, 20($sp)
    add  $s0, $a0, $zero
    add  $s1, $a1, $zero
    add  $s2, $a2, $zero
    li   $s3, 0
    li   $s4, 0
dr_loop:
    beq  $s3, $s1, dr_done
    sll  $t0, $s3, 2
    add  $t0, $t0, $s0
    lw   $a0, 0($t0)
    jal  aqi_level
    addi $t0, $v0, -1
    sll  $t0, $t0, 2
    add  $t0, $t0, $s2
    lw   $t1, 0($t0)
    addi $t1, $t1, 1
    sw   $t1, 0($t0)
    slti $t2, $v0, 3
    bne  $t2, $zero, dr_next
    addi $s4, $s4, 1
dr_next:
    addi $s3, $s3, 1
    j    dr_loop
dr_done:
    add  $v0, $s4, $zero
    lw   $s0, 0($sp)
    lw   $s1, 4($sp)
    lw   $s2, 8($sp)
    lw   $s3, 12($sp)
    lw   $s4, 16($sp)
    lw   $ra, 20($sp)
    addi $sp, $sp, 24
    jr   $ra

aqi_level:
    li   $v0, 1
    slti $t0, $a0, 51
    bne  $t0, $zero, al_done
    addi $v0, $v0, 1
    slti $t0, $a0, 101
    bne  $t0, $zero, al_done
    addi $v0, $v0, 1
    slti $t0, $a0, 151
    bne  $t0, $zero, al_done
    addi $v0, $v0, 1
    slti $t0, $a0, 201
    bne  $t0, $zero, al_done
    addi $v0, $v0, 1
    slti $t0, $a0, 301
    bne  $t0, $zero, al_done
    addi $v0, $v0, 1
al_done:
    jr   $ra

max_hour:
    lw   $t0, 0($a0)
    li   $t1, 0
    li   $t2, 1
mh_loop:
    beq  $t2, $a1, mh_done
    sll  $t3, $t2, 2
    add  $t3, $t3, $a0
    lw   $t4, 0($t3)
    slt  $t5, $t0, $t4
    beq  $t5, $zero, mh_next
    add  $t0, $t4, $zero
    add  $t1, $t2, $zero
mh_next:
    addi $t2, $t2, 1
    j    mh_loop
mh_done:
    add  $v0, $t0, $zero
    add  $v1, $t1, $zero
    jr   $ra

print_counts:
    add  $t0, $a0, $zero
    la   $t1, names
    li   $t2, 6
pc_loop:
    beq  $t2, $zero, pc_done
    li   $v0, 4
    lw   $a0, 0($t1)
    syscall
    la   $a0, colon
    syscall
    li   $v0, 1
    lw   $a0, 0($t0)
    syscall
    li   $v0, 4
    la   $a0, hrs
    syscall
    addi $t0, $t0, 4
    addi $t1, $t1, 4
    addi $t2, $t2, -1
    j    pc_loop
pc_done:
    jr   $ra