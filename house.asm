.data
# DONOTMODIFYTHISLINE
frameBuffer: .space 0x80000 # 512 wide X 256 high pixels
w: .word 200 
h: .word 150 
d: .word 35 
chr: .word 20 
chg: .word 4 
chb: .word 251 
cdr: .word 188 
cdg: .word 132 
cdb: .word 67 
# DONOTMODIFYTHISLINE
# Your variables go BELOW here only
f: .word 80
r: .word 100
.text
main:
# draw yellow background (512 x 256)
la $t0, frameBuffer # load frame buffer addr
li $t1, 0x20000 # save 512*256 pixels
li $t2, 0x00fcf404 # load yellow color
yellowLoop:
sw $t2, 0($t0) # save frame buffer addr
addi $t0, $t0, 4 # add to next pixel  
addi $t1, $t1, -1 # subtract num of pixels
bnez $t1, yellowLoop # loop until num of pixels isnt zero 
# draw blue house
li $a0,150 # left x-coordinate
lw $a1,w # width  
li $a2,110 # top y-coordinate
lw $a3,h # height 
jal blueHouse
# draw brown door
li $a0,230 # left x-coordinate
lw $a1,d # width  
li $a2,180 # top y-coordinate
lw $a3,f # height/2 of body of house 
jal brownDoor
# draw brown roof
li $a0,150 # left x-coordinate
lw $a1,w # width  
li $a2,10 # top y-coordinate
lw $a3,r # height
jal roof
# exit
exit:
li $v0,1
syscall
# body of the house
blueHouse:
beq $a1,$zero,blueHouseRet # if width == 0, draw nothing
beq $a3,$zero,blueHouseRet # if height == 0, draw nothing
li $t0,0x001404fb # load blue color 
la $t1,frameBuffer # load frame buffer addr
add $a1,$a1,$a0 # width = width + left x-coordinate
add $a3,$a3,$a2 # height = height + top y-coordinate
sll $a0,$a0,2 # shift left by 4 bytes per pixel
sll $a1,$a1,2 # shift left by 4 bytes per pixel 
sll $a2,$a2,11 # shift left by by 512*4 bytes per display row 
sll $a3,$a3,11 # shift left by by 512*4 bytes per display row 
addu $t2,$a2,$t1 # change y value to display row starting address
addu $a3,$a3,$t1 # change y value to display row starting address
addu $a2,$t2,$a0 # change y value to rectangle row starting address
addu $a3,$a3,$a0 # change y value to rectangle row starting address
addu $t2,$t2,$a1 # find the ending address for 1st rectangle row
li $t4,0x800 # bytes per display row
# loop for Y value
blueHouseY:
move $t3,$a2 # start at left side, points to current pixel for blueHouseX
# loop for X value
blueHouseX:
sw $t0,($t3) 
addiu $t3,$t3,4
bne $t3,$t2,blueHouseX # if not past the right side of rectangle, keep going
addu $a2,$a2,$t4 # increment one row worth for the left side
addu $t2,$t2,$t4 # increment one row worth for the right side pointers
bne $a2,$a3,blueHouseY # if not at the bottom of rectangle, keep going
# return
blueHouseRet:
jr $ra # jump when done
# door of the house
brownDoor:
beq $a1,$zero,brownDoorRet # if width == 0, draw nothing
beq $a3,$zero,brownDoorRet # if height == 0, draw nothing
li $t0,0x00bc8443 # load brown color
la $t1,frameBuffer # load frame buffer addr
add $a1,$a1,$a0 # width = width + left x-coordinate
add $a3,$a3,$a2 # height = height + top y-coordinate
sll $a0,$a0,2 # shift left by 4 bytes per pixel
sll $a1,$a1,2 # shift left by 4 bytes per pixel 
sll $a2,$a2,11 # shift left by by 512*4 bytes per display row
sll $a3,$a3,11 # shift left by by 512*4 bytes per display row
addu $t2,$a2,$t1 # change y value to display row starting address
addu $a3,$a3,$t1 # change y value to display row starting address
addu $a2,$t2,$a0 # change y value to rectangle row starting address
addu $a3,$a3,$a0 # change y value to rectangle row starting address
addu $t2,$t2,$a1 # find the ending address for 1st rectangle row
li $t4,0x800 # bytes per display row
# loop for Y value
brownDoorY:
move $t3,$a2 # start at left side, points to current pixel for brownDoorX
# loop for X value
brownDoorX:
sw $t0,($t3)
addiu $t3,$t3,4
bne $t3,$t2,brownDoorX # if not past the right side of rectangle, keep going
addu $a2,$a2,$t4 # increment one row worth for the left side
addu $t2,$t2,$t4 # increment one row worth for the right side pointers
bne $a2,$a3,brownDoorY # if not at the bottom of rectangle, keep going
# return
brownDoorRet:
jr $ra # jump when done
# roof of the house
roof:
beq $a1,$zero,roofRet # if width == 0, draw nothing
beq $a3,$zero,roofRet # if height == 0, draw nothing
li $t0,0x00bc8443 # load brown color
la $t1,frameBuffer # load frame buffer addr
add $a1,$a1,$a0 # width = width + left x-coordinate
add $a3,$a3,$a2 # height = height + top y-coordinate
sll $a0,$a0,2 # shift left by 4 bytes per pixel
sll $a1,$a1,2 # shift left by 4 bytes per pixel 
sll $a2,$a2,11 # shift left by by 512*4 bytes per display row
sll $a3,$a3,11 # shift left by by 512*4 bytes per display row
addu $t2,$a2,$t1 # change y value to display row starting address
addu $a3,$a3,$t1 # change y value to display row starting address
addu $a2,$t2,$a0 # change y value to rectangle row starting address
addu $a3,$a3,$a0 # change y value to rectangle row starting address
addu $t2,$t2,$a1 # find the ending address for 1st rectangle row
li $t4,0x800 # bytes per display row
move $s0,$t2 # calculating the inverse slope (x/y)
add  $t2,$a2,$t2  # calculating midpoint
srl  $t2,$t2,1 # start from midpoint
move $a2,$t2 # end from midpoint
# loop for Y
roofY:
move $t3,$a2 # start at left side, points to current pixel for roofX
addi $t2,$t2,4 # incrementing the ending 
addi $a2,$a2,-4 # incrementing the starting
# loop for X
roofX:
sw $t0,($t3)
addiu $t3,$t3,4
blt $t3,$t2,roofX # if not past the right side of rectangle, keep going
addu $a2,$a2,$t4 # increment one row worth for the left side
addu $t2,$t2,$t4 # increment one row worth for the right side pointers
blt $a2,$a3,roofY # if not at the bottom of rectangle, keep going
# return 
roofRet:
jr $ra # jump when done


