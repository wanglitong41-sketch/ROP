set pagination off
set confirm off
set disassembly-flavor intel
file work/rop
break *0x8048e9b
break *0x8048ea1
run < work/input-offset.txt
printf "\n=== after gets (0x8048e9b) ===\n"
printf "eip=%p ebp=%p esp=%p eax(buf)=%p\n", $eip, $ebp, $esp, $eax
printf "ebp-buf = %d (0x%x)\n", $ebp-$eax, $ebp-$eax
printf "stack around buf:\n"
x/4wx $eax
continue
printf "\n=== at main ret (0x8048ea1) ===\n"
printf "eip=%p ebp=%p esp=%p\n", $eip, $ebp, $esp
printf "[esp] (return address):\n"
x/1wx $esp
printf "stack around old ebp:\n"
x/6wx $esp-8
quit
