# $(brew --prefix gperftools)/lib
/opt/homebrew/opt/gcc/bin/gcc-15 src/*.c -Iinclude \
    -L/opt/homebrew/Cellar/gperftools/2.17.2/lib \
    -lprofiler -g -o clox
CPUPROFILE=./profile.log ./clox test.lox