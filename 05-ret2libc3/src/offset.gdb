set pagination off
set confirm off
set disassembly-flavor intel
file work/ret2libc3_patched
break *0x804868f
break *0x8048695
run < work/input-offset.txt
printf "\n=== after gets (0x804868f) ===\n"
printf "eip=%p ebp=%p esp=%p eax(buf1)=%p\n", $eip, $ebp, $esp, $eax
printf "ebp-buf1 = %d (0x%x)\n", $ebp-$eax, $ebp-$eax
x/4wx $eax
continue
printf "\n=== at main ret (0x8048695) ===\n"
printf "eip=%p ebp=%p esp=%p\n", $eip, $ebp, $esp
printf "[esp]:\n"
x/1wx $esp
x/6wx $esp-8
quit
