set pagination off
set confirm off
set disassembly-flavor intel
file work/ret2libc1
break *0x8048683
break *0x8048689
run < work/input-offset.txt
printf "\n=== after gets (0x8048683) ===\n"
printf "eip=%p ebp=%p esp=%p eax(buf)=%p\n", $eip, $ebp, $esp, $eax
printf "ebp-buf = %d (0x%x)\n", $ebp-$eax, $ebp-$eax
x/4wx $eax
continue
printf "\n=== at main ret (0x8048689) ===\n"
printf "eip=%p ebp=%p esp=%p\n", $eip, $ebp, $esp
printf "[esp]:\n"
x/1wx $esp
printf "stack around old ebp:\n"
x/6wx $esp-8
quit
