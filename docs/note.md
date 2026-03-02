# HDLBits 笔记

> 在网页上的题目名字和点进去后的题目名字不相同, 我这里把两个名字都写上了

## Getting Started

无

## Verilog Language

### Basics

#### Simple wire (Wire)

`Verilog` 中的 `wire` 是方向性的，只能从源流向目标。它只能被驱动（driven）或者被连接（connected）。在 `Verilog` 中的连续赋值时把右侧的信号值驱动到左侧的线路上
连续是指右侧的值改变，赋值也会继续改变

[解答](../src/Verilog-Language/Basics/Simple-wire/top_module.v)

```verilog
module top_module( input in, output out );
    assign out = in;
endmodule
```

#### Four wires (wire4)

assign 的顺序不重要，他表达的是事物之间的连接

[解答](../src/Verilog-Language/Basics/Four-wires/top_module.v)

```verilog
module top_module(
    input a,b,c,
    output w,x,y,z
);

assign w = a;
assign x = b;
assign y = b;
assign z = c;

endmodule
```

#### Inverter (Notgate)

[解答](../src/Verilog-Language/Basics/Inverter/top_module.v)

```verilog
module top_module (
    input in,
    output out
);
    assign out = ~in;
endmodule
```

#### AND gate (Andgate)

[解答](../src/Verilog-Language/Basics/AND-gate/top_module.v)

```verilog
module top_module (
    input a,
    input b,
    output out
);

assign out = a & b;

endmodule
```

#### NOR gate (Norgate)

[解答](../src/Verilog-Language/Basics/NOR-gate/top_module.v)

```verilog
module top_module (
    input a,
    input b,
    output out
);
    assign out = ~(a | b);

endmodule
```

#### XNOR gate(Xnorgate)

位XNOR 运算符是 `^` 没有逻辑XNOR 运算符

[解答](../src/Verilog-Language/Basics/XNOR-gate/top_module.v)

```verilog
module top_module (
    input a,
    input b,
    output out
);
    assign out = ~(a ^ b);
endmodule
```

#### Declaring wires(Wire decl)

[解答](../src/Verilog-Language/Basics/Declaring-wires/top_module.v)

```verilog
`default_nettype none
module top_module (
    input a,
    input b,
    input c,
    input d,
    output out,
    output out_n
);

    assign out = a & b | c & d;
    assign out_n = ~(a & b | c & d);

endmodule
```

#### 7458 chip

[解答](../src/Verilog-Language/Basics/7458-chip/top_module.v)

```verilog
`default_nettype none
module top_module (
    input p1a, p1b, p1c, p1d, p1e, p1f,
    output p1y,
    input p2a, p2b, p2c, p2d,
    output p2y
);

    assign p1y = p1a & p1b & p1c | p1d & p1e & p1f;
    assign p2y = p2a & p2b | p2c & p2d;

endmodule
```

### Vectors

#### Vectors(Vector0)

声明向量时,把维度放在向量名称前面
`[99:0]` 表明这个这是 `big-endian` 位编号,高位在前,低位在后,所以 `vec[99]` 是最高位, `vec[0]` 是最低位

这里和 `CPU` 的大小端不一致, `CPU` 大小端指的是字节的存储方式, `Verilog` 的大小端指的是位的编号方式

[解答](../src/Verilog-Language/Vectors/Vector0/top_module.v)

```verilog
module top_module (
    input wire [2:0] vec,
    output wire [2:0] outv,
    output wire  o2,
    output wire  o1,
    output wire  o0
);

    assign outv = vec;
    assign o2 = vec[2];
    assign o1 = vec[1];
    assign o0 = vec[0];

endmodule
```

#### Vectors in more detail(Vector1)

向量语法

```verilog
type [upper:lower] vector_name;
```

`upper` 和 `lower` 是整数常量, `upper` 必须大于或等于 `lower`, 向量的位数是 `upper - lower + 1`

向量的大小端一经确定不能修改

`Verilog` 默认的网络类型是 `wire`, 也就是说如果你没有显式地声明一个网络类型, 编译器就会把它当作一个 `wire` 来处理, 这可能会导致一些难以检测的错误, 比如拼写错误或者忘记声明一个网络类型
这种情况就是隐式网络
隐式网络是难以检测的错误来源, `default_nettype none` 可以禁止隐式网络的使用, 这样就可以在编译时检测到这些错误
这个指令的意思是默认的网络类型是 `none`, 也就是说如果你没有显式地声明一个网络类型, 编译器就会报错
但是这样做同样存在问题:因为这就减少了 `Verilog` 的灵活性, 你必须显式地声明每一个网络类型, 这可能会增加代码的冗长性
具体讨论见 []
如果在项目中使用了第三方代码, 这个指令会影响到别的文件的编译
因为这个第三方代码利用了隐式网络, 我们需要在自己的代码最后加上
``default_nettype wire`` 来恢复默认的网络类型, 这样就不会影响到第三方代码的编译了

[解答](../src/Verilog-Language/Vectors/Vector1/top_module.v)

```verilog
`default_nettype none     // Disable implicit nets. Reduces some types of bugs.
module top_module (
    input wire [15:0] in,
    output wire [7:0] out_hi,
    output wire [7:0] out_lo
);

    assign out_hi = in[15:8];
    assign out_lo = in[7:0];

endmodule
```

