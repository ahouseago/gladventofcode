import gleam/bool
import gleam/int
import gleam/io
import gleam/list
import gleam/result
import gleam/string
import simplifile

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/year2026/input/day04.txt")
  let lines =
    string.trim(input)
    |> string.split("\n")

  let part1 =
    list.fold(lines, 0, fn(sum, line) {
      case smallest_pattern(line, [""]) {
        Ok(pattern) -> sum + string.length(pattern)
        Error(_) -> {
          io.println("Error finding pattern with line: " <> line)
          sum
        }
      }
    })
  io.println("Part 1: " <> int.to_string(part1))

  let part2 =
    string.join(lines, "")
    |> smallest_pattern([""])
    |> echo
    |> result.unwrap("")
    |> string.length()
  io.println("Part 2: " <> int.to_string(part2))
}

pub fn get_repitition(pattern, length) -> String {
  let p = string.length(pattern)
  string.repeat(pattern, length / p) <> string.slice(pattern, 0, length % p)
}

const letters = ["r", "o", "y", "g", "b", "v"]

pub fn unknown_options(prefix) {
  list.map(letters, string.append(prefix, _))
}

/// Compares the given barcode with the pattern, allowing "?" characters in the
/// barcode to be substituted with any character.
pub fn compare(pattern, barcode) {
  use <- bool.guard(string.length(pattern) != string.length(barcode), False)
  use <- bool.guard(pattern == "", True)

  let left = string.pop_grapheme(pattern)
  let right = string.pop_grapheme(barcode)
  case left, right {
    Error(Nil), Error(Nil) -> True
    Error(Nil), Ok(..) | Ok(..), Error(Nil) -> False
    Ok(#(l, _)), Ok(#(r, _)) if r != "?" && l != r -> False
    Ok(#(_, lrest)), Ok(#(_, rrest)) -> compare(lrest, rrest)
  }
}

pub fn smallest_pattern(
  barcode: String,
  patterns: List(String),
) -> Result(String, Nil) {
  let g = string.pop_grapheme(barcode)
  use <- bool.guard(
    result.is_error(g),
    list.sort(patterns, fn(a, b) {
      int.compare(string.length(a), string.length(b))
    })
      |> list.first(),
  )
  let assert Ok(#(first, rest)) = g
  let first = case first == "?" {
    False -> [first]
    True -> letters
  }
  let patterns =
    list.flat_map(patterns, fn(p) { list.map(first, string.append(p, _)) })
  case
    list.filter(patterns, fn(p) {
      compare(get_repitition(p, string.length(rest)), rest)
    })
  {
    [p, ..] -> Ok(p)
    [] -> smallest_pattern(rest, patterns)
  }
}
