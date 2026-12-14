# Ma nguon 2 -- gio co chi so AQI cao nhat
.data
aqi:  .word  62,  58,  55,  52,  50,  57,  78, 112, 135, 128, 104,  92
      .word  85,  80,  83,  95, 118, 152, 168, 155, 131, 108,  88,  70
m1:   .asciiz "Cao nhat: "
m2:   .asciiz " luc "
m3:   .asciiz " gio\n"
.text
.globl main
main:
  la   $a0, aqi           # lan goi 1: ca ngay
  li   $a1, 24
  jal  max_hour
  add  $a0, $v0, $zero
  add  $a1, $v1, $zero
  jal  print_max
  # >>> lan goi 2: 8 gio dau ngay (gio 0 den gio 7)
  la   $a0, aqi
  li   $a1, 8
  jal  max_hour
  add  $a0, $v0, $zero
  add  $a1, $v1, $zero
  jal  print_max
  # >>> lan goi 3: 12 gio cuoi ngay, bat dau tu aqi[12]
  la   $a0, aqi
  addi $a0, $a0, 48        # 12 * 4 = 48 byte
  li   $a1, 12
  jal  max_hour
  add  $a0, $v0, $zero
  add  $a1, $v1, $zero
  addi $a1, $a1, 12
  jal  print_max
  li   $v0, 10
  syscall

# max_hour: $a0 = dia chi mang, $a1 = so phan tu (>= 1)
#   tra ve $v0 = gia tri lon nhat, $v1 = chi so cua no
#   (neu co nhieu gia tri bang nhau, lay chi so nho nhat)
max_hour:
  # >>> Buoc 2.2
  lw   $t0, 0($a0)         # t0 = max = a[0]
  li   $t1, 0              # t1 = chi so cua max
  li   $t2, 1              # t2 = i = 1
mh_loop:
  slt  $t3, $t2, $a1       # i < n ?
  beq  $t3, $zero, mh_end
  sll  $t4, $t2, 2   
  add  $t4, $a0, $t4
  lw   $t5, 0($t4) 
  slt  $t6, $t0, $t5
  beq  $t6, $zero, mh_next
  add  $t0, $t5, $zero
  add  $t1, $t2, $zero
mh_next:
  addi $t2, $t2, 1
  j    mh_loop
mh_end:
  add  $v0, $t0, $zero
  add  $v1, $t1, $zero
  jr   $ra

# print_max (cho san): $a0 = chi so AQI, $a1 = gio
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
