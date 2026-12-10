set pagination off
set confirm off
set disassembly-flavor intel
file work/ret2libc2
break *0x80486c5
run < work/input-chain.txt

printf "\n=== 1) main ret (0x80486c5) ===\n"
printf "eip=%p esp=%p ebp=%p\n", $eip, $esp, $ebp
printf "chain:\n"
x/6wx $esp

tbreak *0x804843d
continue
printf "\n=== 2) pop ebx; ret (0x804843d), after gets(buf2) ===\n"
printf "eip=%p esp=%p\n", $eip, $esp
printf "buf2 contents:\n"
x/s 0x804a080
printf "stack:\n"
x/4wx $esp

tbreak *0x8048490
continue
printf "\n=== 3) system@plt (0x8048490) ===\n"
printf "eip=%p esp=%p\n", $eip, $esp
printf "stack at system entry (return addr, arg):\n"
x/3wx $esp
printf "argument at [esp+4]:\n"
x/s *(int*)($esp+4)
quit
