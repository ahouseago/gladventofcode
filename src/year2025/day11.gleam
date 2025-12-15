import gleam/int
import gleam/io
import gleam/list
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

  let part1 = build_graph(input, Out, "you") |> find_outputs(0, _)
  io.println("Part 1: " <> int.to_string(part1))

  let part2 =
    build_graph(input, Out, "svr")
    |> find_outputs_passing_dac_fft(0, _, False, False)
  io.println("Part 2: " <> int.to_string(part2))
}

type Graph {
  Node(name: String, outputs: List(Graph))
  Out
}

fn build_graph(
  input: List(#(String, List(String))),
  graph: Graph,
  start: String,
) -> Graph {
  case list.find(input, fn(n) { n.0 == start }), graph {
    Ok(#(name, outputs)), Out ->
      Node(name, list.map(outputs, build_graph(input, Out, _)))
    Ok(#(name, outputs)), Node(_, _) ->
      Node(..graph, outputs: [
        Node(name, list.map(outputs, build_graph(input, graph, _))),
        ..graph.outputs
      ])
    Error(_), _ -> graph
  }
}

fn find_outputs(count: Int, graph: Graph) {
  case graph {
    Out -> count + 1
    Node(_, outputs) -> list.fold(outputs, count, find_outputs)
  }
}

fn find_outputs_passing_dac_fft(
  count: Int,
  graph: Graph,
  passed_dac: Bool,
  passed_fft: Bool,
) {
  case graph {
    Out if passed_dac && passed_fft -> count + 1
    Out -> count
    Node(name, outputs) ->
      list.fold(outputs, count, fn(c, o) {
        find_outputs_passing_dac_fft(
          c,
          o,
          passed_dac || name == "dac",
          passed_fft || name == "fft",
        )
      })
  }
}
