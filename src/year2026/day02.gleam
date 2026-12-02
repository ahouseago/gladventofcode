import gleam/int
import gleam/io
import gleam/list
import gleam/string
import simplifile

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/year2026/input/day02.txt")
  let waypoints =
    string.trim(input)
    |> string.split("")
    |> list.fold([], fn(ls, l) {
      let n = case l {
        "r" -> 0
        "o" -> 1
        "y" -> 2
        "g" -> 3
        "b" -> 4
        "v" -> 5
        s -> {
          echo s
          panic as "unknown letter in input"
        }
      }
      [n, ..ls]
    })
    |> list.reverse()

  let part1 = walk(waypoints, 0, 0)
  io.println("Part 1: " <> int.to_string(part1))

  let part2 =
    list.sort(waypoints, fn(a, b) {
      case a, b {
        0, _ | _, 0 -> int.compare(a, b)
        _, _ -> int.compare(b, a)
      }
    })
    |> walk(0, 0)
  io.println("Part 2: " <> int.to_string(part2))
}

fn walk(waypoints: List(Int), dist: Int, prev: Int) {
  case waypoints {
    [] -> dist
    [w, ..rest] -> {
      let dist_to_next = case w == prev {
        True -> 6
        False -> { w - prev + 6 } % 6
      }
      walk(rest, dist + dist_to_next, w)
    }
  }
}
