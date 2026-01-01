///|
/// JSON 值的抽象语法树定义

///|
pub(all) enum Value {
  Null
  Bool(Bool)
  Number(Double)
  String(String)
  Array(Array[Value])
  Object(Array[(String, Value)])
} derive(Eq, Compare)

///|
/// 手动实现 Show trait 用于格式化输出

///|
pub impl Show for Value with output(self, logger) {
  match self {
    Null => logger.write_string("null")
    Bool(b) => logger.write_string(if b { "true" } else { "false" })
    Number(n) => logger.write_string(n.to_string())
    String(s) => {
      logger.write_string("\"")
      logger.write_string(s)
      logger.write_string("\"")
    }
    Array(arr) => {
      logger.write_string("[")
      let mut first = true
      for item in arr {
        if !first {
          logger.write_string(", ")
        }
        item.output(logger)
        first = false
      }
      logger.write_string("]")
    }
    Object(obj) => {
      logger.write_string("{")
      let mut first = true
      for pair in obj {
        if !first {
          logger.write_string(", ")
        }
        logger.write_string("\"")
        logger.write_string(pair.0)
        logger.write_string("\": ")
        pair.1.output(logger)
        first = false
      }
      logger.write_string("}")
    }
  }
}
