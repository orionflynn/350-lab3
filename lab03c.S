.section .text

.globl lab03c

lab03c:     
   MOVZ X1, #0                           //set X1 to 0 (i = 0)
   ADRP X0, initial_value                //get first part of initial_value address
   ADD X0, X0, :lo12:initial_value       //get page offset of initial_value address
   ADRP X2, my_array                     //get first part of my_array address
   ADD X2, X2, :lo12:my_array            //get page offset of my_array address
   LDUR X3, [X0]						 //load initial_value value into register X3				

loop:     
   CMP X1, #10                           //compare X1 to 10
   beq finish                            //if X1 equals 10 go to finish (i < 10)
   lsl X5, X1, #3                        //convert i to 8
   STR X3, [X2, X5] 
   ADD X3, X3, #1        
   ADD X1, X1, #1    
   B loop

finish:
   BR X30


.section       .data
my_array:	.space 80  
initial_value: .quad 5
