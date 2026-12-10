set pagination off
set confirm off
set disassembly-flavor intel
file work/ret2libc1
break *0x8048689
run < work/payload-system.bin

printf "\n=== 1) main ret (0x8048689) ===\n"
printf "eip=%p esp=%p ebp=%p\n", $eip, $esp, $ebp
printf "chain:\n"
x/4wx $esp

tbreak *0x8048460
continue
printf "\n=== 2) system@plt (0x8048460) ===\n"
printf "eip=%p esp=%p\n", $eip, $esp
printf "stack at system entry (return addr, arg):\n"
x/3wx $esp
printf "argument at [esp+4]:\n"
x/s *(int*)($esp+4)
quit
