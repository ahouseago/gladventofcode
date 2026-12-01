import gleam/float
import gleam/int
import gleam/list
import gleam/result
import gleam/string
import simplifile

// The clerk quickly discovers that there are still invalid IDs in the ranges
// in your list. Maybe the young Elf was doing other silly patterns as well?
//
// Now, an ID is invalid if it is made only of some sequence of digits repeated
// at least twice. So, 12341234 (1234 two times), 123123123 (123 three times),
// 1212121212 (12 five times), and 1111111 (1 seven times) are all invalid IDs.
//
// From the same example as before:
//
// 11-22 still has two invalid IDs, 11 and 22.
// 95-115 now has two invalid IDs, 99 and 111.
// 998-1012 now has two invalid IDs, 999 and 1010.
// 1188511880-1188511890 still has one invalid ID, 1188511885.
// 222220-222224 still has one invalid ID, 222222.
// 1698522-1698528 still contains no invalid IDs.
// 446443-446449 still has one invalid ID, 446446.
// 38593856-38593862 still has one invalid ID, 38593859.
// 565653-565659 now has one invalid ID, 565656.
// 824824821-824824827 now has one invalid ID, 824824824.
// 2121212118-2121212124 now has one invalid ID, 2121212121.
// Adding up all the invalid IDs in this example produces 4174379265.
//
// What do you get if you add up all of the invalid IDs using these new rules?

type Range {
  Range(start: String, end: Int)
}

pub fn main() {
  let assert Ok(input) =
    simplifile.read("./src/year2025/input/day02.txt") |> result.map(string.trim)

  let ranges =
    string.split(input, ",")
    |> list.map(fn(range_str) {
      case string.split(range_str, "-") {
        [start_str, end_str] -> {
          let assert Ok(end) = int.parse(end_str)
          Range(start_str, end)
        }
        _ -> panic
      }
    })

  let part_one =
    list.fold(ranges, 0, fn(count, range) {
      let invalid = echo get_invalid_ids([], range.start, range.end)
      int.sum(invalid) + count
    })

  echo part_one
}

pub fn get_invalid_ids(
  invalid_ids: List(Int),
  start_id: String,
  end: Int,
) -> List(Int) {
  let digit_count = string.length(start_id)
  let is_invalid_id = case digit_count >= 2 && digit_count % 2 == 0 {
    True -> {
      let first_half = string.slice(start_id, 0, digit_count / 2)
      let second_half = string.slice(start_id, digit_count / 2, digit_count)
      first_half == second_half
    }
    False -> False
  }

  let assert Ok(start) = int.parse(start_id)
  let next = next_double(start)
  let assert Ok(next_int) = int.parse(next)

  case is_invalid_id, next_int <= end {
    True, True -> get_invalid_ids([start, ..invalid_ids], next, end)
    True, False -> [start, ..invalid_ids]
    False, True -> get_invalid_ids(invalid_ids, next, end)
    False, False -> invalid_ids
  }
}

pub fn next_even_digit(id: Int) -> Int {
  let digit_count = int.to_string(id) |> string.length
  case digit_count % 2 == 0 {
    True -> id
    False -> {
      let assert Ok(next_even) =
        int.power(10, int.to_float(digit_count)) |> result.map(float.round)
      next_even
    }
  }
}

// Finds the next higher integer comprised of a doubled sequence.
pub fn next_double(id: Int) -> String {
  let str = next_even_digit(id) |> int.to_string
  let digit_count = string.length(str)
  let assert Ok(first_half) = string.slice(str, 0, digit_count / 2) |> int.parse
  let assert Ok(second_half) =
    string.slice(str, digit_count / 2, digit_count) |> int.parse
  let max = case first_half <= second_half {
    True -> first_half + 1
    False -> first_half
  }

  int.to_string(max) |> string.repeat(2)
}

// 11, 22, etc. 101, 111, 202, 222, etc., 1010, 1111, 1212, etc., 11111, 22222,
// etc., 100100, 101010, 101101, 102102, 111111, etc. 
pub fn next_repeated_id(id: Int) -> String {
  let str = int.to_string(id)
  let digit_count = string.length(str)
  let splits = factors_gt1(digit_count)
  echo splits
  ""
}

// Returns factors of n other than 1 and itself.
pub fn factors_gt1(n: Int) -> List(Int) {
  int.range(2, n - 1, [], fn(factors, x) {
    case n % x == 0 {
      True -> [x, ..factors]
      False -> factors
    }
  })
}
