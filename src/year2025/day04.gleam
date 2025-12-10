import gleam/int
import gleam/io
import gleam/list
import gleam/result
import gleam/string
import simplifile

pub fn main() {
  let input =
    simplifile.read("./src/year2025/input/day04.txt")
    |> result.unwrap("")
    |> string.trim()

  let width =
    string.split_once(input, "\n")
    |> result.map(fn(pair) { string.length(pair.0) })
    |> result.unwrap(0)
  // let height = string.split(input, "\n") |> list.length

  let rolls =
    string.replace(input, "\n", "")
    |> string.to_graphemes()
    |> list.index_fold([], fn(rolls, char, index) {
      case char {
        "@" -> {
          let new = #(index % width, index / width)
          [new, ..rolls]
        }
        _ -> rolls
      }
    })

  let part1 =
    rolls
    |> list.fold([], fn(valid, pos) {
      let #(x, y) = pos
      let neighbours = [
        #(x - 1, y - 1),
        #(x - 1, y + 1),
        #(x + 1, y - 1),
        #(x + 1, y + 1),
        #(x - 1, y),
        #(x + 1, y),
        #(x, y - 1),
        #(x, y + 1),
      ]
      let is_valid =
        list.filter(neighbours, fn(neighbour) {
          list.contains(rolls, neighbour)
        })
        |> list.length
        < 4
      case is_valid {
        True -> [pos, ..valid]
        False -> valid
      }
    })

  io.println("Part 1: " <> int.to_string(list.length(part1)))

  let part2 = list.length(rolls) - { repeat_remove(rolls) |> list.length }
  io.println("Part 2: " <> int.to_string(part2))
}

fn repeat_remove(rolls) -> List(#(Int, Int)) {
  let unreachable =
    list.fold(rolls, [], fn(unreachable, pos) {
      let #(x, y) = pos
      let neighbours = [
        #(x - 1, y - 1),
        #(x - 1, y + 1),
        #(x + 1, y - 1),
        #(x + 1, y + 1),
        #(x - 1, y),
        #(x + 1, y),
        #(x, y - 1),
        #(x, y + 1),
      ]
      let is_reachable =
        list.filter(neighbours, fn(neighbour) {
          list.contains(rolls, neighbour)
        })
        |> list.length
        < 4
      case is_reachable {
        True -> unreachable
        False -> [pos, ..unreachable]
      }
    })
  case list.length(unreachable) == list.length(rolls) {
    True -> unreachable
    False -> repeat_remove(unreachable)
  }
}
