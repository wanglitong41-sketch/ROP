set pagination off
set confirm off
set disassembly-flavor intel
unset environment
set environment PWD /home/wanglitong26/projects/软件安全实验2A/experiments/02-ret2shellcode
set environment SHLVL 0
file /home/wanglitong26/projects/软件安全实验2A/experiments/02-ret2shellcode/work/ret2shellcode
break *0x80485c6
run < work/payload-stack.bin

printf "\n=== at main ret (0x80485c6) ===\n"
printf "eip=%p esp=%p ebp=%p\n", $eip, $esp, $ebp
printf "return slot [esp]:\n"
x/1wx $esp
printf "stack bytes at 0xffffdcbc:\n"
x/40bx 0xffffdcbc
printf "\n=== stack mapping ===\n"
info proc mappings
quit
