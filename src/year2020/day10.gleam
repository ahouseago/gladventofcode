import gleam/int
import gleam/io
import gleam/list
import gleam/result
import gleam/string
import simplifile

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/year2020/input/day10.txt")
  let assert Ok(numbers) =
    string.trim(input)
    |> string.split("\n")
    |> list.map(int.parse)
    |> result.all()

  let max = list.max(numbers, int.compare) |> result.unwrap(0)
  let sorted = list.sort([0, max + 3, ..numbers], int.compare)
  let diffs =
    list.zip(sorted, list.rest(sorted) |> result.unwrap([]))
    |> list.fold(#(0, 0), fn(diffs, pair) {
      case pair.1 - pair.0 {
        1 -> #(diffs.0 + 1, diffs.1)
        3 -> #(diffs.0, diffs.1 + 1)
        _ -> diffs
      }
    })

  let part1 = diffs.0 * diffs.1
  io.println("part 1: " <> int.to_string(part1))
}
