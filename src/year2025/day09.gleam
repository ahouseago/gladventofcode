import gleam/int
import gleam/io
import gleam/list
import gleam/option.{None, Some}
import gleam/result
import gleam/string
import simplifile

pub fn main() {
  let input =
    simplifile.read("./src/year2025/input/day09.txt")
    |> result.unwrap("")
    |> string.trim()
    |> string.split("\n")
    |> list.map(fn(line) {
      let assert Ok([x, y]) =
        string.split(line, ",")
        |> list.map(int.parse)
        |> result.all()
      #(x, y)
    })

  let part1 =
    list.combination_pairs(input)
    |> list.fold(None, fn(max, coords) {
      let #(#(x1, y1), #(x2, y2)) = coords
      let area =
        { int.absolute_value(x1 - x2) + 1 }
        * { int.absolute_value(y1 - y2) + 1 }
      case max {
        None -> Some(area)
        Some(m) if area >= m -> Some(area)
        Some(m) -> Some(m)
      }
    })
    |> option.unwrap(0)

  io.println("Part 1: " <> int.to_string(part1))
}
