import gleam/dict
import gleam/function
import gleam/int
import gleam/list
import gleam/regexp
import gleam/result
import gleam/string
import simplifile

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/year2024/input/day01.txt")
  let assert Ok(re) = regexp.from_string("\\s+")

  let lines = string.trim(input) |> string.split("\n")
  let #(left, right) =
    list.map(lines, fn(line) {
      let nums = regexp.split(re, line)
      case nums {
        [a, b] -> {
          let assert Ok(a) = int.parse(a)
          let assert Ok(b) = int.parse(b)
          #(a, b)
        }
        _ -> panic
      }
    })
    |> list.unzip

  let left = list.sort(left, int.compare)
  let right = list.sort(right, int.compare)

  let part1 =
    list.zip(left, right)
    |> list.fold(0, fn(sum, pair) { sum + int.absolute_value(pair.0 - pair.1) })
  echo part1

  let right_counts = list.group(right, function.identity)
  let part2 =
    list.fold(left, 0, fn(sum, i) {
      let right_count =
        dict.get(right_counts, i) |> result.unwrap([]) |> list.length
      sum + i * right_count
    })
  echo part2
}
