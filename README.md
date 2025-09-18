# 《Crafting Interpreters》第二部分clox VM
在mac上编译运行
## 脚本含义
- build.sh: 编译release版本
- run.sh: 编译debug版本并使用gperftools对test.lox（仓库中未包含）进行profile
- profile.sh: 使用pprof查看run.sh生成的profile.log文件
- test_tool.sh: 使用原书仓库中的测试case进行测试，需要安装dart等