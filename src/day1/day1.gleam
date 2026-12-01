import gleam/dict
import gleam/int
import gleam/list
import gleam/result

pub fn run(ids: List(Int)) -> Int {
  ids
  |> list.fold(dict.new(), fn(acc, id) {
    let count = dict.get(acc, id) |> result.unwrap(0)
    let count = count + 1
    let frequencies = dict.insert(acc, id, count)

    frequencies
  })
  |> dict.fold([], fn(acc, id, freq) {
    acc
    |> list.prepend(#(id, freq))
    // Part 2: reverse input to compare
    |> list.sort(fn(a, b) { int.compare(b.1, a.1) })
    |> list.take(3)
  })
  |> list.fold(1, fn(acc, c) { acc * c.0 })
}
