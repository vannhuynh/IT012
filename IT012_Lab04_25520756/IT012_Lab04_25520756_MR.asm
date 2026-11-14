.data
m2:      .asciiz ": "
nl:      .asciiz "\n"
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
usage:   .space 48
cnt:     .word 0, 0, 0, 0
mb:      .asciiz "Bac "

.text
.globl main
main:
  la   $s0, reading
  la   $s1, usage
  addi $s2, $zero, 0
  addi $s3, $zero, 12
  addi $s4, $zero, 0      # tong
  addi $s5, $zero, 0      # max
  addi $s6, $zero, 0      # thang max
Loop:
  beq  $s2, $s3, Done
  sll  $t1, $s2, 2
  add  $t2, $t1, $s0
  lw   $t3, 0($t2)
  lw   $t4, 4($t2)
  sub  $t5, $t4, $t3
  add  $t6, $t1, $s1
  sw   $t5, 0($t6)
  add  $s4, $s4, $t5
  slt  $t7, $s5, $t5
  beq  $t7, $zero, Skip
  move $s5, $t5
  addi $s6, $s2, 1
Skip:
  addi $s2, $s2, 1
  j    Loop
Done:
  la   $s7, cnt
  addi $s2, $zero, 0
Loop2:
  beq  $s2, $s3, Print
  sll  $t1, $s2, 2
  add  $t1, $t1, $s1
  lw   $t0, 0($t1)
  slti $t2, $t0, 101
  bne  $t2, $zero, B1
  slti $t2, $t0, 151
  bne  $t2, $zero, B2
  slti $t2, $t0, 201
  bne  $t2, $zero, B3
  addi $t3, $zero, 3
  j    Inc
B1:
  addi $t3, $zero, 0
  j    Inc
B2:
  addi $t3, $zero, 1
  j    Inc
B3:
  addi $t3, $zero, 2
Inc:
  sll  $t3, $t3, 2
  add  $t3, $t3, $s7
  lw   $t4, 0($t3)
  addi $t4, $t4, 1
  sw   $t4, 0($t3)
  addi $s2, $s2, 1
  j    Loop2

Print:
  addi $s2, $zero, 0
  addi $s3, $zero, 4
Loop3:
  beq  $s2, $s3, Exit
  li   $v0, 4
  la   $a0, mb
  syscall
  addi $a0, $s2, 1
  li   $v0, 1
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  sll  $t1, $s2, 2
  add  $t1, $t1, $s7
  lw   $a0, 0($t1)
  li   $v0, 1
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  addi $s2, $s2, 1
  j    Loop3
Exit:
  li   $v0, 10
  syscall