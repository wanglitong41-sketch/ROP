set pagination off
set confirm off
break *0x080485c5
run < work/input-live-gdb.bin
printf "=== at main leave (0x80485c5) ===\n"
printf "ebp=0x%08x  buf=ebp-0x6c=0x%08x\n", $ebp, $ebp-0x6c
printf "saved EBP [ebp]=0x%08x\n", *(unsigned int*)$ebp
printf "return slot [ebp+4]=0x%08x\n", *(unsigned int*)($ebp+4)
printf "first 32 bytes at buf:\n"
x/32bx $ebp-0x6c
printf "=== debugger sets [ebp+4]=buf and continues ===\n"
set *(unsigned int*)($ebp+4) = $ebp-0x6c
delete breakpoints
continue
