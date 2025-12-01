$Env:CC = "clang-cl"
$Env:CL = "/clang:-MJ- -w"
nmake.exe clean
nmake.exe all | Select-String -Pattern "\{.*" > compile_commands.json
