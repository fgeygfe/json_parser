///|
fn main {
  println("=== JSON Parser Demo ===")
  println("")

  // 示例 1: 解析简单对象
  let json1 = "{\"name\": \"Alice\", \"age\": 30, \"active\": true}"
  println("Input 1: " + json1)
  match @json_parser.parse(json1) {
    Ok(value) => {
      println("✅ Parsing successful!")
      println("Output: " + @json_parser.stringify(value))
    }
    Err(err) => println("❌ Parse error: " + err)
  }
  println("")

  // 示例 2: 解析数组
  let json2 = "[1, 2, 3, \"hello\", true, null]"
  println("Input 2: " + json2)
  match @json_parser.parse(json2) {
    Ok(value) => {
      println("✅ Parsing successful!")
      println("Output: " + @json_parser.stringify(value))
    }
    Err(err) => println("❌ Parse error: " + err)
  }
  println("")

  // 示例 3: 解析嵌套对象
  let json3 = "{\"user\": {\"name\": \"Bob\", \"scores\": [95, 87, 92]}, \"status\": \"active\"}"
  println("Input 3: " + json3)
  match @json_parser.parse(json3) {
    Ok(value) => {
      println("✅ Parsing successful!")
      println("Output: " + @json_parser.stringify(value))
    }
    Err(err) => println("❌ Parse error: " + err)
  }
}
