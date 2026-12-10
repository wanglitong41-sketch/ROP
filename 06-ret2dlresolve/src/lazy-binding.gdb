set pagination off
set confirm off
file work/pwn200_partial_relro_32
break *0x8049050
break *0x80491d3
run < work/input-hello.txt
printf "\n=== 1) read@plt entry (before first resolution) ===\n"
printf "eip=%p esp=%p\n", $eip, $esp
printf "GOT[read] @0x804c008: "
x/1wx 0x804c008
printf "PLT stub bytes at 0x8049050: "
x/3i 0x8049050
continue
printf "\n=== 2) after read returns (0x80491d3) ===\n"
printf "eip=%p esp=%p ebp=%p\n", $eip, $esp, $ebp
printf "GOT[read] @0x804c008: "
x/1wx 0x804c008
printf "resolved target: "
x/1i *(unsigned int*)0x804c008
quit
