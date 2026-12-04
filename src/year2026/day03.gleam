import gleam/int
import gleam/io
import gleam/list
import gleam/result
import gleam/string
import iv
import simplifile

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/year2026/input/day03.txt")
  let lines =
    string.trim(input)
    |> string.split("\n")
    |> list.map(fn(line) {
      string.split(line, "")
      |> list.map(fn(c) { c == "#" })
      |> iv.from_list()
    })
    |> iv.from_list()
  let width = iv.get(lines, 0) |> result.unwrap(iv.new()) |> iv.size()
  let height = iv.size(lines)
  let grid = iv.flatten(lines)
  // echo width
  // echo height

  let part1 =
    iv.index_fold(grid, 0, fn(squares, has_tree, i) {
      let is_end_of_row = { i + 1 } % width == 0
      case has_tree && !is_end_of_row {
        False -> squares
        True -> {
          // check others
          let c = i % width
          let r = i / height
          // io.println("\ntop left: " <> print(c, r, width))
          int.range(i + 1, i + width - c, 0, fn(num_squares, n) {
            case iv.at(grid, n) |> result.unwrap(False) {
              False -> num_squares
              True -> {
                let side_length = n - i
                // io.println("sides: " <> int.to_string(side_length))
                // io.println("top right: " <> print(n % width, n / height, width))
                // io.println("bottom left: " <> print(c, r + side_length, width))
                // io.println(
                //   "bottom right: "
                //   <> print(c + side_length, r + side_length, width),
                // )
                let bottom_left =
                  iv.at(grid, to_grid(c, r + side_length, width))
                  |> result.unwrap(False)
                let bottom_right =
                  iv.at(grid, to_grid(c + side_length, r + side_length, width))
                  |> result.unwrap(False)
                // io.println(
                //   "\t"
                //   <> print(n, r)
                //   <> " tree "
                //   <> print(c, r + { n - c } * width + c)
                //   <> " - found: "
                //   <> bool.to_string(bottom_left && bottom_right),
                // )
                case bottom_left && bottom_right {
                  True -> {
                    // io.println(
                    //   "found at "
                    //   <> print(c, r, width)
                    //   <> " sides "
                    //   <> int.to_string(side_length),
                    // )
                    num_squares + 1
                  }
                  False -> num_squares
                }
              }
            }
          })
          + squares
        }
      }
    })

  io.println("Part 1: " <> int.to_string(part1))
}

fn print(x, y, w) {
  "("
  <> int.to_string(x)
  <> ","
  <> int.to_string(y)
  <> ") - "
  <> int.to_string(to_grid(x, y, w))
}

fn to_grid(x, y, w) {
  y * w + x
}
