import gleam/int
import gleam/io
import gleam/list
import gleam/result
import gleam/string
import simplifile

pub fn main() {
  let input =
    simplifile.read("./src/year2025/input/day07.txt")
    |> result.unwrap("")
    |> string.trim()
    |> string.split("\n")

  let beams =
    list.first(input)
    |> result.unwrap("")
    |> indexes_of("S")

  let paths_to_check =
    list.rest(input)
    |> result.unwrap([])
    |> list.filter(string.contains(_, "^"))

  let splitter_count =
    string.join(paths_to_check, "") |> indexes_of("^") |> list.length()

  let #(_beams, unused_splitters) =
    list.fold(paths_to_check, #(beams, 0), fn(acc, line) {
      let #(beams, unused_splitters) = acc
      let splitters = indexes_of(line, "^")
      let used_splitters = list.filter(splitters, list.contains(beams, _))
      let unused = list.length(splitters) - list.length(used_splitters)
      let new_beams =
        list.fold(beams, [], fn(beams, b) {
          case list.contains(splitters, b) {
            True -> [b - 1, b + 1, ..beams] |> list.unique()
            False -> [b, ..beams]
          }
        })
      #(new_beams, unused_splitters + unused)
    })

  let part1 = splitter_count - unused_splitters
  io.println("Part 1: " <> int.to_string(part1))

  let beam_pos = list.first(beams) |> result.unwrap(0)

  // echo list.map(paths_to_check, indexes_of(_, "^"))

  let part2 = check_paths(beam_pos, paths_to_check, 1)
  io.println("Part 2: " <> int.to_string(part2 / 2))
}

fn indexes_of(str: String, char: String) -> List(Int) {
  string.to_graphemes(str)
  |> list.index_fold([], fn(indexes, c, i) {
    case c == char {
      True -> [i, ..indexes]
      False -> indexes
    }
  })
}

fn check_paths(beam_pos: Int, paths: List(String), timeline_count: Int) -> Int {
  case paths {
    [] -> timeline_count + 1
    [path, ..rest] -> {
      let splitters = indexes_of(path, "^")
      // io.println(
      //   string.join(splitters |> list.map(int.to_string), ",")
      //   <> " | beam at "
      //   <> int.to_string(beam_pos)
      //   <> " | timelines: "
      //   <> int.to_string(timeline_count),
      // )
      case list.contains(splitters, beam_pos) {
        True -> {
          check_paths(beam_pos - 1, rest, timeline_count)
          + check_paths(beam_pos + 1, rest, timeline_count)
        }
        False -> check_paths(beam_pos, rest, timeline_count)
      }
    }
  }
}
