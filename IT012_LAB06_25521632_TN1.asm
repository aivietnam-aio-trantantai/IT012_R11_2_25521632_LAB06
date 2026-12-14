.data
prompt: .asciiz "Nhap chi so AQI (0-500): "
err:    .asciiz "Chi so khong hop le\n"
msg:    .asciiz "Muc "
dash:   .asciiz " - "
nl:     .asciiz "\n"
n1:     .asciiz "Tot"
n2:     .asciiz "Trung binh"
n3:     .asciiz "Kem"
n4:     .asciiz "Xau"
n5:     .asciiz "Rat xau"
n6:     .asciiz "Nguy hai"
        .align 2
names:  .word n1, n2, n3, n4, n5, n6

.text
.globl main
main:
input:
    li   $v0, 4
    la   $a0, prompt
    syscall
    li   $v0, 5
    syscall
    add  $s0, $v0, $zero
    slt  $t0, $s0, $zero
    bne  $t0, $zero, invalid
    slti $t0, $s0, 501
    beq  $t0, $zero, invalid
    add  $a0, $s0, $zero
    jal  aqi_level
    add  $s1, $v0, $zero
    li   $v0, 4
    la   $a0, msg
    syscall
    li   $v0, 1
    add  $a0, $s1, $zero
    syscall
    li   $v0, 4
    la   $a0, dash
    syscall
    la   $t1, names
    addi $t2, $s1, -1
    sll  $t2, $t2, 2
    add  $t1, $t1, $t2
    lw   $a0, 0($t1)
    li   $v0, 4
    syscall
    li   $v0, 4
    la   $a0, nl
    syscall
    li   $v0, 10
    syscall

invalid:
    li   $v0, 4
    la   $a0, err
    syscall
    j    input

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