import gleam/int
import gleam/io
import gleam/list
import gleam/result
import gleam/string
import simplifile

pub fn main() {
  let input =
    simplifile.read("./src/year2025/input/day03.txt")
    |> result.unwrap("")
    |> string.trim()
    |> string.split("\n")
    |> list.map(string.split(_, ""))

  let part1 = max_joltage(input, 2)
  io.println("part 1: " <> int.to_string(part1))

  let part2 = max_joltage(input, 12)
  io.println("part 2: " <> int.to_string(part2))
}

fn max_joltage(input: List(List(String)), num_batteries: Int) -> Int {
  input
  |> list.map(fn(line) {
    list.combinations(line, num_batteries)
    |> list.map(fn(number) {
      string.join(number, "") |> int.parse |> result.unwrap(0)
    })
    |> list.max(int.compare)
    |> result.unwrap(0)
  })
  |> list.fold(0, int.add)
}
