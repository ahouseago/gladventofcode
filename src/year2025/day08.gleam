import gleam/float
import gleam/int
import gleam/io
import gleam/list
import gleam/order
import gleam/result
import gleam/string
import simplifile

pub fn main() {
  let input =
    simplifile.read("./src/year2025/input/day08.txt")
    |> result.unwrap("")
    |> string.trim()
    |> string.split("\n")
    |> list.map(parse_point)

  let distances =
    list.combination_pairs(input)
    |> list.map(fn(pair) {
      let assert Ok(xs) = int.power({ pair.0 }.x - { pair.1 }.x, 2.0)
      let assert Ok(ys) = int.power({ pair.0 }.y - { pair.1 }.y, 2.0)
      let assert Ok(zs) = int.power({ pair.0 }.z - { pair.1 }.z, 2.0)
      let assert Ok(dist) = float.square_root(xs +. ys +. zs)
      #(pair.0, pair.1, dist)
    })
    |> list.sort(fn(points1, points2) { float.compare(points1.2, points2.2) })

  let circuits = list.map(input, list.wrap)
  let connected_circuits = connect_circuits_n_times(distances, circuits, 1000)
  let part1 =
    connected_circuits
    |> list.map(list.length)
    |> list.sort(fn(a, b) { int.compare(a, b) |> order.negate })
    |> list.take(3)
    |> list.fold(1, int.multiply)
  io.println("part 1: " <> int.to_string(part1))

  let part2 = final_connection_x_coord_product(distances, circuits, 0)
  io.println("part 2: " <> int.to_string(part2))
}

/// Connects circuits together by closest first, up to max_connections times.
fn connect_circuits_n_times(
  point_distances: List(#(Point, Point, Float)),
  circuits: List(List(Point)),
  max_connections: Int,
) -> List(List(Point)) {
  // print_circuits(circuits)
  case point_distances, max_connections > 0 {
    [#(p1, p2, _), ..rest], True -> {
      let assert Ok(a_circuit) = list.find(circuits, list.contains(_, p1))
      let assert Ok(b_circuit) = list.find(circuits, list.contains(_, p2))
      case a_circuit, b_circuit {
        a, b if a == b ->
          connect_circuits_n_times(rest, circuits, max_connections - 1)
        a, b -> {
          let merged = list.append(a, b)
          let filtered =
            list.filter(circuits, fn(c) { c != a_circuit && c != b_circuit })
          connect_circuits_n_times(
            rest,
            [merged, ..filtered],
            max_connections - 1,
          )
        }
      }
    }
    [], _ | _, False -> circuits
  }
}

/// Gets the product of the x coordinates of the last connection made to connect
/// all circuits.
fn final_connection_x_coord_product(
  point_distances: List(#(Point, Point, Float)),
  circuits: List(List(Point)),
  last_connection_x_product: Int,
) -> Int {
  case point_distances, list.length(circuits) > 1 {
    [#(p1, p2, _), ..rest], True -> {
      let assert Ok(a_circuit) = list.find(circuits, list.contains(_, p1))
      let assert Ok(b_circuit) = list.find(circuits, list.contains(_, p2))
      case a_circuit, b_circuit {
        a, b if a == b ->
          final_connection_x_coord_product(
            rest,
            circuits,
            last_connection_x_product,
          )
        a, b -> {
          let merged = list.append(a, b)
          let filtered =
            list.filter(circuits, fn(c) { c != a_circuit && c != b_circuit })
          final_connection_x_coord_product(rest, [merged, ..filtered], {
            p1.x * p2.x
          })
        }
      }
    }
    _, _ -> last_connection_x_product
  }
}

type Point {
  Point(x: Int, y: Int, z: Int)
}

fn parse_point(line: String) -> Point {
  let coords = string.split(line, ",")
  case coords {
    [x_str, y_str, z_str] -> {
      let assert Ok(x) = int.parse(x_str)
      let assert Ok(y) = int.parse(y_str)
      let assert Ok(z) = int.parse(z_str)
      Point(x, y, z)
    }
    _ -> panic
  }
}
// fn print_circuits(circuits: List(List(Point))) {
//   let out = list.length(circuits) |> int.to_string <> " circuits:"
//   let circuits =
//     list.map(circuits, fn(c) {
//       list.fold(c, "", fn(circuit, p) {
//         circuit
//         <> " P("
//         <> int.to_string(p.x)
//         <> ","
//         <> int.to_string(p.y)
//         <> ","
//         <> int.to_string(p.z)
//         <> ")"
//       })
//     })
//     |> string.join("\n")
//   io.println(out <> "\n" <> circuits)
// }
