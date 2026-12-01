import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option.{None, Some}
import gleam/result
import gleam/string
import simplifile

pub fn main() {
  let input =
    simplifile.read("./src/year2025/input/day11.txt")
    |> result.unwrap("")
    |> string.trim()
    |> string.split("\n")
    |> list.map(fn(line) {
      let assert [machine, outputs] = string.split(line, ":")
      #(machine, string.trim(outputs) |> string.split(" "))
    })
    |> dict.from_list

  let part1 = build_graph(input, Out, "you", None) |> find_outputs(0, _)
  io.println("Part 1: " <> int.to_string(part1))

  let server_to_dac = echo build_graph(input, Out, "svr", Some("dac"))
  let dac_to_fft = build_graph(input, Out, "dac", Some("fft"))
  let fft_to_out = build_graph(input, Out, "fft", None)

  let part2 =
    list.map(
      [
        server_to_dac,
        dac_to_fft,
        fft_to_out,
      ],
      find_outputs(0, _),
    )
    |> int.sum()

  io.println("Part 2: " <> int.to_string(part2))
  ""
}

type Graph {
  Node(name: String, outputs: List(Graph))
  Out
}

// Maybe this would be better going from end to start? That way we wouldn't go
// down paths that don't lead to the output if `end` is set.
fn build_graph(
  input: dict.Dict(String, List(String)),
  graph: Graph,
  start: String,
  end: option.Option(String),
) -> Graph {
  case dict.get(input, start), graph, end {
    Ok(outputs), Out, _ ->
      Node(start, list.map(outputs, build_graph(input, Out, _, end)))
    _, Node(_, _), Some(end) if start == end -> graph
    Ok(outputs), Node(_, _), _ ->
      Node(..graph, outputs: [
        Node(start, list.map(outputs, build_graph(input, graph, _, end))),
        ..graph.outputs
      ])
    _, Node(_, _), None | Error(_), _, _ -> graph
  }
}

fn find_outputs(count: Int, graph: Graph) {
  case graph {
    Out -> count + 1
    Node(_, outputs) -> list.fold(outputs, count, find_outputs)
  }
}
// fn find_outputs_passing_dac_fft(
//   count: Int,
//   graph: Graph,
//   passed_dac: Bool,
//   passed_fft: Bool,
// ) {
//   case graph {
//     Out if passed_dac && passed_fft -> count + 1
//     Out -> count
//     Node(name, outputs) ->
//       list.fold(outputs, count, fn(c, o) {
//         find_outputs_passing_dac_fft(
//           c,
//           o,
//           passed_dac || name == "dac",
//           passed_fft || name == "fft",
//         )
//       })
//   }
// }
