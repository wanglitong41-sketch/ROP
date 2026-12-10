set pagination off
set confirm off
file work/ret2libc3_patched
break main
run < work/input-hello.txt
info proc mappings
info sharedlibrary
quit
