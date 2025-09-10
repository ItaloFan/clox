# 测试脚本
curDir=$(pwd)
testDir="/Users/didi/Dev/craftinginterpreters-master"
logFile="$curDir/test.log"
cd "$testDir"

dart tool/bin/test.dart clox --interpreter "$curDir/clox" > "$logFile" 2>&1
cd - # go back to previous directory