import gleam/int
import gleam/io
import gleam/list
import gleam/regexp
import gleam/result
import gleam/string
import simplifile

pub fn main() {
  let assert Ok(re) = regexp.from_string(" +")

  let input =
    simplifile.read("./src/year2025/input/day06.txt")
    |> result.unwrap("")
    |> string.trim()
    |> regexp.replace(re, _, " ")
    |> string.split("\n")
    |> list.map(fn(line) { string.trim(line) |> string.split(" ") })

  let assert [operators, ..numbers] = list.reverse(input)

  let columns =
    list.transpose(numbers)
    |> list.map(fn(col) {
      list.map(col, fn(num) {
        let assert Ok(num) = int.parse(num)
        num
      })
    })
  let part1 =
    list.zip(operators, columns)
    |> list.fold(0, fn(sum, col) {
      let #(op, nums) = col
      case op {
        "+" -> sum + list.fold(nums, 0, int.add)
        "*" -> sum + list.fold(nums, 1, int.multiply)
        _ -> sum
      }
    })

  io.println("Part 1: " <> int.to_string(part1))
}
