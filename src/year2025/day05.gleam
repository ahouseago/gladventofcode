import gleam/int
import gleam/io
import gleam/list
import gleam/order
import gleam/result
import gleam/string
import simplifile

pub fn main() {
  let assert [ranges, ids] =
    simplifile.read("./src/year2025/input/day05.txt")
    |> result.unwrap("")
    |> string.trim()
    |> string.split("\n\n")

  let ranges = string.split(ranges, "\n") |> list.map(parse_range)
  let ids =
    string.split(ids, "\n")
    |> list.map(int.parse)
    |> result.all()
    |> result.unwrap([])

  let part1 =
    list.fold(ids, 0, fn(num_fresh, id) {
      case
        list.any(ranges, fn(range) { id >= range.start && id <= range.end })
      {
        True -> num_fresh + 1
        False -> num_fresh
      }
    })

  io.println("Part 1: " <> int.to_string(part1))

  let ordered_ranges =
    list.sort(ranges, fn(a, b) {
      case a, b {
        Range(start:, ..), Range(start: start1, ..) if start < start1 ->
          order.Lt
        Range(start:, ..), Range(start: start1, ..) if start > start1 ->
          order.Gt
        Range(end:, ..), Range(end: end1, ..) if end < end1 -> order.Lt
        Range(end:, ..), Range(end: end1, ..) if end > end1 -> order.Gt
        _, _ -> order.Eq
      }
    })

  let part2 =
    ordered_ranges
    |> remove_overlaps(0)
    |> list.fold(0, fn(total, range) { total + { range.end + 1 - range.start } })

  io.println("Part 2: " <> int.to_string(part2))
}

fn remove_overlaps(ranges: List(Range), highest_end: Int) -> List(Range) {
  case ranges {
    [] -> []
    [first, ..rest] -> {
      case first.end <= highest_end, first.start <= highest_end {
        True, _ -> remove_overlaps(rest, highest_end)
        False, True -> [
          Range(start: highest_end + 1, end: first.end),
          ..remove_overlaps(rest, first.end)
        ]
        False, False -> [first, ..remove_overlaps(rest, first.end)]
      }
    }
  }
}

type Range {
  Range(start: Int, end: Int)
}

fn parse_range(range_str: String) -> Range {
  case string.split(range_str, "-") {
    [start_str, end_str] -> {
      let assert Ok(start) = int.parse(start_str)
      let assert Ok(end) = int.parse(end_str)
      Range(start, end)
    }
    _ -> panic
  }
}
