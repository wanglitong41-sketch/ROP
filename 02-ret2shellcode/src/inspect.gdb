set pagination off
set confirm off
set disassembly-flavor intel
file work/ret2shellcode
break *0x8048598
break *0x80485b4
run < work/input-offset.txt

printf "\n=== 1) after call gets (0x8048598) ===\n"
printf "eip=%p ebp=%p esp=%p eax(buf)=%p\n", $eip, $ebp, $esp, $eax
printf "ebp-buf = %d (0x%x)\n", $ebp-$eax, $ebp-$eax
printf "stack around buf:\n"
x/4wx $eax
continue

printf "\n=== 2) after strncpy (0x80485b4) ===\n"
printf "eip=%p ebp=%p esp=%p\n", $eip, $ebp, $esp
printf "buf2 @ 0x804a080:\n"
x/40bx 0x804a080
printf "\n=== mappings around 0x804a000 ===\n"
info proc mappings
quit
