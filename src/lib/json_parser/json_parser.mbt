///|
/// JSON 解析器主模块
/// 提供解析 JSON 字符串的接口
///|

///|
/// 解析 JSON 字符串，返回解析结果
///|
pub fn parse(json_str : String) -> Result[@ast.Value, String] {
  let tokens = @lexer.tokenize(json_str)
  let mut index = 0
  
  fn read_token() -> (@parser.Token, Int, Int) {
    if index < tokens.length() {
      let token = tokens[index]
      index += 1
      token
    } else {
      (@parser.EOF, 0, 0)
    }
  }
  
  try @parser.json_value(read_token, 0) catch {
    err => Err(err.to_string())
  } noraise {
    result => Ok(result)
  }
}

///|
/// 将 JSON 值格式化为字符串
///|
pub fn stringify(value : @ast.Value) -> String {
  value.to_string()
}
