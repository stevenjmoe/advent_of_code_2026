import gleam/dict
import gleam/int
import gleam/list
import gleam/set
import gleam/string

fn unique_pairs(cols: List(Int)) -> List(#(Int, Int)) {
  unique_pairs_loop(cols, [])
}

fn unique_pairs_loop(
  cols: List(Int),
  acc: List(#(Int, Int)),
) -> List(#(Int, Int)) {
  case cols {
    [] -> acc
    [head, ..tail] -> {
      let pairs =
        list.fold(tail, acc, fn(acc, col) { list.prepend(acc, #(head, col)) })

      unique_pairs_loop(tail, pairs)
    }
  }
}

fn parse_grid(map: String) {
  let lines = string.split(map, "\n")

  list.index_fold(lines, dict.new(), fn(rows, line, row) {
    let cols =
      line
      |> string.to_graphemes
      |> list.index_fold(set.new(), fn(cols, char, col) {
        case char {
          "#" -> set.insert(cols, col)
          _ -> cols
        }
      })

    case set.is_empty(cols) {
      True -> rows
      False -> dict.insert(rows, row, cols)
    }
  })
}

fn is_square(grid: dict.Dict(Int, set.Set(Int)), row: Int, pair: #(Int, Int)) {
  let #(a, b) = pair
  let target_row = row + int.absolute_value(b - a)

  case dict.get(grid, target_row) {
    Ok(cols) -> set.contains(cols, a) && set.contains(cols, b)
    _ -> False
  }
}

pub fn part1(map: String) -> Int {
  let grid = parse_grid(map)

  dict.fold(grid, 0, fn(count, row, cols) {
    cols
    |> set.to_list
    |> unique_pairs
    |> list.fold(count, fn(count, pairs) {
      case is_square(grid, row, pairs) {
        True -> count + 1
        False -> count
      }
    })
  })
}
