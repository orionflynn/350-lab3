.section .text

.globl lab03b 

lab03b:     
   MOVZ X1, #0                 //set X1(i) to 0
   ADRP X0, UIN				   //get first part of UIN address
   ADD X0, X0, :lo12:UIN	   //get page offset of UIN addess
   LDUR X3, [X0]			   //load UIN value into X3

loop:     
   CMP X1, #10				   //compare X1(i) to 10
   beq finish				   //if X1(i) equals 10 go to finish
   SUB X3, X3, #1              //subtract 1 from X3 (UIN = UIN - 1)
   ADD X1, X1, #1              //add 1 to X1 (i ++)
   B loop					   //branch to loop

finish:
   STUR X3, [X0,0]			   //store our final UIN value in our UIN address
   BR X30					   //branch back to main
	
.section       .data
UIN:	.quad 30
