set pagination off
set confirm off
set disassembly-flavor intel
file work/ret2libc3_patched
break *0x8048695
run < work/input-leak.txt
printf "\n=== 1) main ret (0x8048695) ===\n"
printf "eip=%p esp=%p ebp=%p\n", $eip, $esp, $ebp
printf "chain:\n"
x/4wx $esp

tbreak *0x8048460
continue
printf "\n=== 2) puts@plt (0x8048460) ===\n"
printf "eip=%p esp=%p\n", $eip, $esp
printf "stack ([esp]=return, [esp+4]=arg):\n"
x/3wx $esp
printf "GOT[__libc_start_main] value:\n"
x/1wx 0x804a024
printf "bytes at GOT entry:\n"
x/8bx 0x804a024
quit
