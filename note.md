# 笔记

## 杂记

- 每个compiler对应一个closure(function)

## 函数
function中的变量和值都是作为constant放在同一个数组中
比如：
``` lox
var a = "string";
```
此时constant长度为2，idx 0 为 'a'，idx 1指向"string"

## 局部变量

局部变量名称并不会加入constant table，它们的名称只在编译时有意义，用于后续引用时确定栈上的序号

举个例子：
``` lox
{
    var a = 1;
    var b = 2;
    var c = a + b;
}
```
运行时，栈上的值会：
``` text
|1  |2  | // a和b定义，存在栈上
|1  |2  |1  |2  | //编译时确定取序号0和1的值到栈上
|1  |2  |3  | // 求和，c的值存在于栈上
```


## 闭包
**闭包整体流程**
### 编译阶段
1. 编译变量名(namedVariable)时，首先检查局部变量，否则尝试检查upvalue。如果最近邻closure(enclosing)内有该变量，upvalue 'isLocal'，enclosing的被捕捉到的`local`标记为Captured；否则'nonLocal'。Captured标签用于决定local从栈上退出时（endScope，作用域结束），是直接pop还是提升为upvalue。
2. 发出 OP_CLOSURE 指令时，会根据上述信息在其后添加一个参数列表：`[isLocal?1:0, upvalue_index, ...]`，其长度和function中的upvalueCount一致
### 运行阶段
1. 解释 OP_CLOSURE ，如果是local upvalue，从callFrame（属于enclosing closure）窗口起点根据index获得闭包变量在栈上的位置；非local upvalue说明已经被enclosing closure捕获了，从callFrame可以直接获取。
2. 注意上一步的local upvalue值为NIL_VAL，实际的值要到退出upvalue作用域时再赋，upvalue的location也从栈上的位置改为该值obj的地址。解释 OP_CLOSURE 过程中，虚拟机的openUpvalues保存栈上未弹出的upvalue链表，保证不同函数获取及修改同一个值。
