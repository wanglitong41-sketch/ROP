set pagination off
set confirm off
set disassembly-flavor intel
unset environment
file work/ret2shellcode
break *0x8048598
run < work/input-offset.txt
printf "BUF=%p EBP=%p OFFSET=%d\n", $eax, $ebp, $ebp-$eax
quit
