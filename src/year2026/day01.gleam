import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/pair
import gleam/result
import gleam/string
import simplifile

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/year2026/input/day01.txt")
  let lines =
    string.trim(input)
    |> string.split("\n")
    |> list.fold([], fn(ls, l) {
      case int.parse(l) {
        Ok(n) -> [n, ..ls]
        Error(_) -> ls
      }
    })
  let crates =
    list.fold(lines, dict.new(), fn(d, l) {
      dict.insert(d, l, result.unwrap(dict.get(d, l), 0) + 1)
    })
    |> dict.to_list()
    |> list.sort(fn(a, b) { int.compare(pair.second(b), pair.second(a)) })

  let part1 =
    list.take(crates, 3)
    |> list.fold(1, fn(product, c) { pair.first(c) |> int.multiply(product) })

  io.println("Part 1: " <> int.to_string(part1))

  let part2 =
    list.reverse(crates)
    |> list.take(3)
    |> list.fold(1, fn(product, c) { pair.first(c) |> int.multiply(product) })
  io.println("Part 2: " <> int.to_string(part2))
}
