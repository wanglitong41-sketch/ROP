set pagination off
set confirm off
file work/pwn200_partial_relro_32
break *0x80491cb
break *0x80491db
run < work/input-offset.bin
printf "\n=== 1) before read(0, buf, 256) at 0x80491cb ===\n"
printf "ebp=%p esp=%p eax(buf)=%p\n", $ebp, $esp, $eax
printf "ebp - buf = %d (0x%x)\n", $ebp-$eax, $ebp-$eax
continue
printf "\n=== 2) at vuln ret (0x80491db) ===\n"
printf "ebp=%p esp=%p\n", $ebp, $esp
printf "[esp] = "
x/1wx $esp
quit
