.data
m1:      .asciiz "Thang "
m2:      .asciiz ": "
mt:      .asciiz "Tong: "
mm:      .asciiz "Thang cao nhat: "
lp:      .asciiz " ("
rp:      .asciiz ")"
nl:      .asciiz "\n"
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995

usage:   .space 48
# Ma nguon 8 – dien nang tung thang
.text
.globl main
main:
  la   $s0, reading     # $s0 = dia chi nen reading
  la   $s1, usage       # $s1 = dia chi nen usage
  addi $s2, $zero, 0    # i = 0
  addi $s3, $zero, 12     # n = 12 thang
  addi $s4, $zero, 0      # tong = 0
  addi $s5, $zero, 0      # max = 0
  addi $s6, $zero, 0      # thang max = 0
Loop:
  # >>> thoat neu i == n
  beq  $s2, $s3, Done 
  # >>> tinh dia chi reading[i]
  sll  $t1, $s2, 2
  add  $t2, $t1, $s0
  # >>> $t3 = reading[i], $t4 = reading[i+1]
  lw   $t3, 0($t2)
  lw   $t4, 4($t2) 
  # >>> $t5 = $t4 - $t3 (dien nang thang i+1)
  sub  $t5, $t4, $t3 
  # >>> tinh dia chi usage[i], luu $t5 vao usage[i]
  add  $t6, $t1, $s1
  sw   $t5, 0($t6)
  
  add  $s4, $s4, $t5      # tong += $t5
  slt  $t7, $s5, $t5      # $t7 = 1 neu max < thang hien tai
  beq  $t7, $zero, Skip   # khong lon hon thi bo qua
  move $s5, $t5           # max = $t5
  addi $s6, $s2, 1        # thang max = i + 1
  
Skip:  
  # >>> in “Thang “, i+1, “: ", $t5, xuong dong
  li   $v0, 4
  la   $a0, m1
  syscall
  
  addi $a0, $s2, 1
  li   $v0, 1
  syscall
  
  li   $v0, 4
  la   $a0, m2
  syscall
  
  move $a0, $t5           # in dien nang thang
  li   $v0, 1
  syscall
  
  li   $v0, 4             # xuong dong
  la   $a0, nl
  syscall
  # >>> i = i + 1, quay lai Loop
  addi $s2, $s2, 1
  j    Loop
Done:
  li   $v0, 4             # "Tong: "
  la   $a0, mt
  syscall
  move $a0, $s4
  li   $v0, 1
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall

  li   $v0, 4             # "Thang cao nhat: "
  la   $a0, mm
  syscall
  move $a0, $s6           # thang
  li   $v0, 1
  syscall
  li   $v0, 4             # " ("
  la   $a0, lp
  syscall
  move $a0, $s5           # dien nang
  li   $v0, 1
  syscall
  li   $v0, 4             # ")"
  la   $a0, rp
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall

  li   $v0, 10
  syscall
