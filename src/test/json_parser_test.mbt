///|
test "parse simple object" {
  let json = "{\"name\": \"test\", \"value\": 42}"
  match @json_parser.parse(json) {
    Ok(value) =>
      match value {
        @ast.Object(pairs) => {
          assert_eq(pairs.length(), 2)
          assert_eq(pairs[0].0, "name")
          match pairs[0].1 {
            @ast.String(s) => assert_eq(s, "test")
            _ => assert_true(false)
          }
          assert_eq(pairs[1].0, "value")
          match pairs[1].1 {
            @ast.Number(n) => assert_eq(n, 42.0)
            _ => assert_true(false)
          }
        }
        _ => assert_true(false)
      }
    Err(_) => assert_true(false)
  }
}

///|
test "parse array" {
  let json = "[1, 2, 3, \"hello\"]"
  match @json_parser.parse(json) {
    Ok(value) =>
      match value {
        @ast.Array(arr) => {
          assert_eq(arr.length(), 4)
          match arr[0] {
            @ast.Number(n) => assert_eq(n, 1.0)
            _ => assert_true(false)
          }
          match arr[3] {
            @ast.String(s) => assert_eq(s, "hello")
            _ => assert_true(false)
          }
        }
        _ => assert_true(false)
      }
    Err(_) => assert_true(false)
  }
}

///|
test "parse boolean and null" {
  let json = "{\"true\": true, \"false\": false, \"null\": null}"
  match @json_parser.parse(json) {
    Ok(value) =>
      match value {
        @ast.Object(pairs) => {
          assert_eq(pairs.length(), 3)
          match pairs[0].1 {
            @ast.Bool(b) => assert_true(b)
            _ => assert_true(false)
          }
          match pairs[1].1 {
            @ast.Bool(b) => assert_false(b)
            _ => assert_true(false)
          }
          match pairs[2].1 {
            @ast.Null => assert_true(true)
            _ => assert_true(false)
          }
        }
        _ => assert_true(false)
      }
    Err(_) => assert_true(false)
  }
}

///|
test "stringify value" {
  let value = @ast.Object([
    ("name", @ast.String("test")),
    ("age", @ast.Number(25.0)),
  ])
  let str = @json_parser.stringify(value)
  // 验证字符串化结果包含关键信息
  assert_true(str.contains("\"name\""))
  assert_true(str.contains("\"test\""))
  assert_true(str.contains("\"age\""))
}
