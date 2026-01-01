# JSON Parser

一个使用 [MoonBit 语言](https://www.moonbitlang.com/) 实现的 JSON 解析器，完全符合 [RFC 7159](https://tools.ietf.org/html/rfc7159) 标准。

[![License](https://img.shields.io/badge/license-Apache--2.0-blue.svg)](LICENSE)
[![MoonBit](https://img.shields.io/badge/MoonBit-0.1.0-orange.svg)](https://www.moonbitlang.com/)

## ✨ 特性

- 🚀 **完整的 JSON 解析** - 支持所有 JSON 数据类型（对象、数组、字符串、数字、布尔值、null）
- 🔧 **基于 MoonYacc** - 使用 LR 语法分析器生成器构建
- ⚡ **基于 MoonLex** - 使用 moonlex 词法分析器生成器，高效且易维护
- 🌳 **AST 生成** - 将 JSON 解析为抽象语法树（Abstract Syntax Tree）
- ✅ **全面测试** - 包含多个测试用例，覆盖各种 JSON 结构
- 📦 **模块化设计** - 清晰的分层架构（Lexer、Parser、AST）
- 🎯 **符合标准** - 完全符合 RFC 7159 JSON 规范

## 📋 支持的 JSON 特性

- ✅ 对象：`{"key": "value"}`
- ✅ 数组：`[1, 2, 3]`
- ✅ 字符串：`"hello world"`（支持转义字符）
- ✅ 数字：整数、浮点数、科学计数法（`123`, `12.34`, `1e10`）
- ✅ 布尔值：`true`, `false`
- ✅ null 值：`null`
- ✅ 嵌套结构：任意深度的对象和数组嵌套
- ✅ Unicode 转义：`\uXXXX` 格式
- ✅ 转义字符：`\"`, `\\`, `\/`, `\b`, `\f`, `\n`, `\r`, `\t`

## 🏗️ 项目结构

```
json_parser/
├── src/
│   ├── lib/
│   │   ├── ast/              # 抽象语法树定义
│   │   │   ├── ast.mbt       # AST 数据结构
│   │   │   └── moon.pkg.json
│   │   ├── lexer/            # 词法分析器
│   │   │   ├── lexer.mbtx    # MoonLex 词法规则定义
│   │   │   ├── lexer.mbt     # MoonLex 生成的代码（自动生成）
│   │   │   └── moon.pkg.json
│   │   ├── parser/           # 语法分析器
│   │   │   ├── parser.mbty   # MoonYacc 语法定义
│   │   │   ├── parser.mbt    # 生成的 Parser 代码（自动生成）
│   │   │   └── moon.pkg.json
│   │   └── json_parser/      # 主接口模块
│   │       ├── json_parser.mbt
│   │       └── moon.pkg.json
│   ├── main/                 # 主程序
│   │   ├── main.mbt
│   │   └── moon.pkg.json
│   └── test/                 # 测试文件
│       ├── json_parser_test.mbt
│       └── moon.pkg.json
├── moon.mod.json             # MoonBit 项目配置
├── LICENSE                   # Apache-2.0 许可证
└── README.md                 # 本文档
```

## 🚀 快速开始

### 前置要求

- [MoonBit CLI](https://www.moonbitlang.com/download/) - 安装 MoonBit 工具链

### 安装

```bash
# 克隆仓库
git clone <repository-url>
cd json_parser

# 构建项目
moon build
```

### 基本使用

```moonbit
fn main {
  // 解析 JSON 字符串
  let json_str = "{\"name\": \"Alice\", \"age\": 30, \"active\": true}"
  
  match @json_parser.parse(json_str) {
    Ok(value) => {
      println("解析成功！")
      println(@json_parser.stringify(value))
    }
    Err(err) => {
      println("解析错误: " + err)
    }
  }
}
```

### 运行示例

```bash
# 编译并运行（JavaScript 目标）
moon run --target js src/main

```

## 🧪 测试

项目包含全面的测试套件，覆盖各种 JSON 解析场景。

### 运行测试

```bash
# 运行所有测试
moon test

# 运行特定目标的测试
moon test --target wasm-gc
moon test --target js
```

### 测试覆盖

测试文件 `src/test/json_parser_test.mbt` 包含以下测试用例：

1. **简单对象测试**
   - 基本键值对：`{"name": "test", "value": 42}`
   - 验证对象结构和值类型

2. **数组测试**
   - 混合类型数组：`[1, 2, 3, "hello"]`
   - 验证数组元素类型

3. **布尔值和 null 测试**
   - 布尔值：`{"true": true, "false": false}`
   - null 值：`{"null": null}`

4. **字符串化测试**
   - 验证 JSON 值的字符串化输出

## 🔧 技术细节

### 词法分析器（Lexer）

词法分析器使用 [MoonLex](https://github.com/moonbitlang/ulex) 生成，负责将 JSON 字符串转换为 Token 流。

**技术实现：**
- 使用 `lexer.mbtx` 文件定义词法规则
- MoonLex 自动生成高效的 DFA 状态机
- 支持字符串转义字符处理
- 支持 Unicode 转义序列（`\uXXXX`）

**支持的 Token 类型：**

```moonbit
Token
  | EOF                      // 文件结束
  | LBRACE                   // {
  | RBRACE                   // }
  | LBRACKET                 // [
  | RBRACKET                 // ]
  | COMMA                    // ,
  | COLON                    // :
  | STRING(String)           // 字符串值
  | NUMBER(String)           // 数字字符串
  | TRUE                     // true
  | FALSE                    // false
  | NULL                     // null
```

### 语法分析器（Parser）

使用 [MoonYacc](https://github.com/moonbitlang/yacc) 生成的 LR 语法分析器。

**语法规则摘要：**

```
json_value → value EOF

value → 
  | STRING
  | NUMBER
  | TRUE
  | FALSE
  | NULL
  | array
  | object

array → 
  | LBRACKET RBRACKET
  | LBRACKET array_elements RBRACKET

array_elements → 
  | value
  | array_elements COMMA value

object → 
  | LBRACE RBRACE
  | LBRACE object_pairs RBRACE

object_pairs → 
  | object_pair
  | object_pairs COMMA object_pair

object_pair → STRING COLON value
```

**数字解析：**

使用辅助函数 `parse_number_string` 将数字字符串解析为 `Double` 类型。如果解析失败，返回 `0.0`。

### 抽象语法树（AST）

解析器生成的 AST 使用以下数据结构：

```moonbit
// JSON 值类型
pub enum Value {
  Null                        // null
  Bool(Bool)                  // true/false
  Number(Double)              // 数字
  String(String)              // 字符串
  Array(Array[Value])         // 数组
  Object(Array[(String, Value)])  // 对象（键值对数组）
}
```

**AST 示例：**

JSON: `{"name": "Alice", "age": 30, "scores": [95, 87, 92]}`

AST:
```
Object([
  ("name", String("Alice")),
  ("age", Number(30.0)),
  ("scores", Array([
    Number(95.0),
    Number(87.0),
    Number(92.0)
  ]))
])
```

## 📚 API 参考

### JSON Parser API

```moonbit
// 解析 JSON 字符串
pub fn parse(json_str : String) -> Result[@ast.Value, String]

// 将 JSON 值格式化为字符串
pub fn stringify(value : @ast.Value) -> String
```

**parse 函数：**

- **参数：**
  - `json_str`: 要解析的 JSON 字符串

- **返回值：**
  - 成功：`Ok(Value)` - JSON 值的 AST
  - 失败：`Err(String)` - 错误信息

**stringify 函数：**

- **参数：**
  - `value`: JSON 值的 AST

- **返回值：**
  - `String` - 格式化的 JSON 字符串

### 使用示例

```moonbit

fn main {
  // 示例 1: 解析简单对象
  let json1 = "{\"name\": \"Alice\", \"age\": 30, \"active\": true}"
  match @json_parser.parse(json1) {
    Ok(value) => {
      println("解析成功！")
      println(@json_parser.stringify(value))
    }
    Err(err) => println("解析错误: " + err)
  }
  
  // 示例 2: 解析数组
  let json2 = "[1, 2, 3, \"hello\", true, null]"
  match @json_parser.parse(json2) {
    Ok(value) => {
      match value {
        @ast.Array(arr) => {
          println("数组长度: " + arr.length().to_string())
        }
        _ => ()
      }
    }
    Err(err) => println("解析错误: " + err)
  }
  
  // 示例 3: 解析嵌套对象
  let json3 = "{\"user\": {\"name\": \"Bob\", \"scores\": [95, 87, 92]}, \"status\": \"active\"}"
  match @json_parser.parse(json3) {
    Ok(value) => println(@json_parser.stringify(value))
    Err(err) => println("解析错误: " + err)
  }
}
```

## 🤝 贡献

欢迎贡献！如果你发现 bug 或有改进建议，请：

1. Fork 本仓库
2. 创建你的特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交你的更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启一个 Pull Request

### 开发指南

1. **修改语法规则**：编辑 `src/lib/parser/parser.mbty`，然后运行 `moon build` 重新生成 parser
2. **修改词法规则**：编辑 `src/lib/lexer/lexer.mbtx`，MoonLex 会自动生成 `lexer.mbt` 文件
3. **添加测试**：在 `src/test/json_parser_test.mbt` 中添加测试用例
4. **重新构建**：`moon build`（会自动运行 MoonLex 和 MoonYacc）
5. **运行测试**：`moon test`

**注意：** 
- `lexer.mbt` 和 `parser.mbt` 是自动生成的，不要手动编辑
- 修改 `lexer.mbtx` 或 `parser.mbty` 后，运行 `moon build` 会自动重新生成对应的 `.mbt` 文件
- 这些生成的文件已添加到 `.gitignore` 中

## 🔮 未来计划

- [ ] 支持 JSON5 扩展语法
- [ ] 添加 JSON Schema 验证
- [ ] 性能优化
- [ ] 更详细的错误信息（包含位置信息）
- [ ] JSON 美化输出（格式化）
- [ ] JSON 压缩输出（去除空白）
- [ ] 流式解析支持（大文件）

## 📄 许可证

本项目采用 Apache-2.0 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情。

## 🙏 致谢

- [MoonBit](https://www.moonbitlang.com/) - 现代化的编程语言
- [MoonYacc](https://github.com/moonbitlang/yacc) - LR 语法分析器生成器
- [MoonLex](https://github.com/moonbitlang/ulex) - 词法分析器生成器

## 📞 联系方式

如有问题或建议，欢迎：
- 提交 Issue
- 发起 Discussion
- 提交 Pull Request

---

**Happy Parsing! 🎉**
