import gleam/int
import gleam/list
import gleam/order
import gleam/regexp
import gleam/string
import simplifile

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/year2024/input/day02.txt")
  let assert Ok(re) = regexp.from_string("\\s+")

  let lines =
    string.trim(input)
    |> string.split("\n")
    |> list.map(fn(line) {
      regexp.split(re, line)
      |> list.map(fn(n) {
        let assert Ok(x) = int.parse(n)
        x
      })
    })

  let num_safe =
    list.fold(lines, 0, fn(num_safe, line) {
      num_safe
      + case is_safe(line, is_ascending(line)) {
        True -> 1
        False -> 0
      }
    })
  echo num_safe

  let t = [
    [7, 6, 4, 2, 1],
    [1, 2, 7, 8, 9],
    [9, 7, 6, 2, 1],
    [1, 3, 2, 4, 5],
    [8, 6, 4, 4, 1],
    [1, 3, 6, 7, 9],
    [10, 3, 6, 7, 9],
    [2, 3, 6, 7, 1],
    [1, 3, 6, 7, 6],
  ]
  echo list.map(t, fn(line) { err_count(line, is_ascending(line)) })
}

pub fn tolerably_safe(windowed, increasing, has_error) {
  case windowed, has_error {
    [[a, b, c], ..], True
      if a < b != increasing || a < c != increasing || b < c != increasing
    -> False
    [[a, b, c]], True
      if a < b != increasing || a < c != increasing || b < c != increasing
    -> True
    [[a, b, c]], False
      if a < b != increasing || a < c != increasing || b < c != increasing
    -> True
    [[a, b, c], ..rest], False ->
      tolerably_safe(rest, increasing, !all_fine(a, b, c, increasing))
    _, _ -> panic
  }
}

fn err_count(record, increasing) {
  list.fold(list.window_by_2(record), 0, fn(errs, pair) {
    errs
    + case
      pair.0 < pair.1 != increasing || int.absolute_value(pair.0 - pair.1) > 3
    {
      True -> 1
      False -> 0
    }
  })
}

fn all_fine(a, b, c, increasing) {
  a < b == increasing && a < c == increasing && b < c == increasing
}

fn is_ascending(l) {
  list.window_by_2(l)
  |> list.fold(0, fn(sum, pair) {
    sum + order.to_int(int.compare(pair.0, pair.1))
  })
  < 0
}

fn is_safe(reports, increasing) {
  case reports {
    [a, b, ..rest] if a < b == increasing -> {
      case a != b && int.absolute_value(a - b) < 4, rest != [] {
        False, _ -> False
        True, False -> True
        True, True -> is_safe([b, ..rest], increasing)
      }
    }
    _ -> False
  }
}
