set pagination off
set confirm off
set disassembly-flavor intel
file work/ret2text
break *0x80486ae
break *0x80486c4
run < work/input-offset.txt
printf "\n=== breakpoint 1: before call gets (0x80486ae) ===\n"
printf "eip=%p ebp=%p esp=%p eax(buf)=%p\n", $eip, $ebp, $esp, $eax
printf "ebp-buf = %d (0x%x)\n", $ebp-$eax, $ebp-$eax
printf "bytes at buf:\n"
x/4wx $eax
continue
printf "\n=== breakpoint 2: main epilogue / leave (0x80486c4) ===\n"
printf "eip=%p ebp=%p esp=%p\n", $eip, $ebp, $esp
printf "saved ebp at [ebp]:\n"
x/1wx $ebp
printf "return address at [ebp+4]:\n"
x/1wx $ebp+4
printf "stack around ebp:\n"
x/8wx $ebp-8
quit
