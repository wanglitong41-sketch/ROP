set pagination off
set confirm off
set disassembly-flavor intel
file work/rop
break *0x8048ea1
run < work/payload-rop.bin

printf "\n=== 1) main ret (0x8048ea1) ===\n"
printf "eip=%p esp=%p ebp=%p\n", $eip, $esp, $ebp
printf "return slot / chain start:\n"
x/6wx $esp

tbreak *0x0806eb90
continue
printf "\n=== 2) pop edx; pop ecx; pop ebx; ret (0x0806eb90) ===\n"
printf "eip=%p esp=%p\n", $eip, $esp
x/4wx $esp

tbreak *0x080bb196
continue
printf "\n=== 3) pop eax; ret (0x080bb196) ===\n"
printf "eip=%p esp=%p\n", $eip, $esp
x/3wx $esp

tbreak *0x08049421
continue
printf "\n=== 4) int 0x80 (0x08049421) ===\n"
printf "eip=%p esp=%p\n", $eip, $esp
printf "eax=%d ebx=%p ecx=%d edx=%d\n", $eax, $ebx, $ecx, $edx
printf "string at ebx:\n"
x/s $ebx
printf "remaining stack:\n"
x/4wx $esp
quit
