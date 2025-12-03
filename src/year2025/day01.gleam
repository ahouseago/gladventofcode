import gleam/int
import gleam/list
import gleam/string
import simplifile

type Instruction {
  Left(Int)
  Right(Int)
}

type State {
  State(position: Int, zero_count: Int)
}

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/year2025/input/day01.txt")
  let lines = string.trim(input) |> string.split("\n")

  let instructions =
    list.map(lines, fn(line) {
      case string.first(line), int.parse(string.drop_start(line, 1)) {
        Ok("L"), Ok(number) -> Left(number)
        Ok("R"), Ok(number) -> Right(number)
        _, _ -> panic
      }
    })

  let initial_state = State(50, 0)

  let part_one =
    list.fold(instructions, initial_state, fn(state, instruction) {
      case instruction {
        Left(n) -> {
          let new_position = { state.position - n } % 100
          case new_position == 0 {
            True -> State(new_position, state.zero_count + 1)
            False -> State(new_position, state.zero_count)
          }
        }
        Right(n) -> {
          let new_position = { state.position + n } % 100
          case new_position == 0 {
            True -> State(new_position, state.zero_count + 1)
            False -> State(new_position, state.zero_count)
          }
        }
      }
    })

  let part_two =
    list.fold(instructions, initial_state, fn(state, instruction) {
      echo state
      echo instruction
      case instruction {
        Left(n) -> {
          let count = n / 100
          let new_position = echo { state.position - n } % 100
          case new_position <= 0 && state.position != 0 {
            True ->
              State({ new_position + 100 } % 100, state.zero_count + 1 + count)
            False ->
              State({ new_position + 100 } % 100, state.zero_count + count)
          }
        }
        Right(n) -> {
          let count = n / 100
          let new_position = echo { state.position + n }
          case new_position == 0 || new_position >= 100 {
            True -> State(new_position % 100, state.zero_count + 1 + count)
            False -> State(new_position, state.zero_count + count)
          }
        }
      }
    })

  echo part_one.zero_count
  echo part_two.zero_count
}
