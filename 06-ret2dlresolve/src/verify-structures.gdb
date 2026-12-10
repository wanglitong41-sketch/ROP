set pagination off
set confirm off
file work/pwn200_partial_relro_32
break *0x80491d3
run < work/input-pwn200_partial_relro_32.bin
printf "\n=== after first read (0x80491d3) ===\n"
printf "eip=%p esp=%p ebp=%p\n", $eip, $esp, $ebp
info proc mappings
tbreak *0x8049020
continue
printf "\n=== at plt0 (0x8049020), after second read ===\n"
printf "eip=%p esp=%p ebp=%p\n", $eip, $esp, $ebp
printf "stack at plt0 (reloc_arg, fake_ret, binsh):\n"
x/4wx $esp
printf "fake data @0x804ce00 (x/24wx):\n"
x/24wx 0x804ce00
printf "fake reloc @0x804ce1c:\n"
x/4wx 0x804ce1c
printf "fake sym @0x804ce0c:\n"
x/4wx 0x804ce0c
printf "versym out-of-range slot @0x8048ca2:\n"
x/2hx 0x8048ca2
printf "read GOT @0x804c008:\n"
x/1wx 0x804c008
quit
