.data
aqi: .word 62, 58, 55, 52, 50, 57, 78, 112, 135, 128, 104, 92
     .word 85, 80, 83, 95, 118, 152, 168, 155, 131, 108, 88, 70
m1:  .asciiz "Cao nhat: "
m2:  .asciiz " luc "
m3:  .asciiz " gio\n"

.text
.globl main
main:
    la   $a0, aqi
    li   $a1, 24
    jal  max_hour
    add  $a0, $v0, $zero
    add  $a1, $v1, $zero
    jal  print_max
    la   $a0, aqi
    li   $a1, 8
    jal  max_hour
    add  $a0, $v0, $zero
    add  $a1, $v1, $zero
    jal  print_max
    la   $a0, aqi
    addi $a0, $a0, 48
    li   $a1, 12
    jal  max_hour
    add  $a0, $v0, $zero
    add  $a1, $v1, $zero
    jal  print_max
    li   $v0, 10
    syscall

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

print_max:
    add  $t0, $a0, $zero
    li   $v0, 4
    la   $a0, m1
    syscall
    li   $v0, 1
    add  $a0, $t0, $zero
    syscall
    li   $v0, 4
    la   $a0, m2
    syscall
    li   $v0, 1
    add  $a0, $a1, $zero
    syscall
    li   $v0, 4
    la   $a0, m3
    syscall
    jr   $ra
    
    
    
    