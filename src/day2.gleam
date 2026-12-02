import gleam/dict
import gleam/list
import gleam/string

const pattern = [
  #("r", 0),
  #("o", 1),
  #("y", 2),
  #("g", 3),
  #("b", 4),
  #("v", 5),
]

pub fn run(instructions: String) -> Int {
  let lookup = dict.from_list(pattern)
  let chars = string.split(string.trim(instructions), "")
  let length = list.length(pattern)

  list.fold(chars, #(0, 0), fn(acc, dest) {
    let #(current_index, total_distance) = acc
    let assert Ok(dest_index) = dict.get(lookup, dest)

    let distance = { dest_index - current_index + length - 1 } % length + 1
    let total_distance = total_distance + distance
    let current_index = dest_index

    #(current_index, total_distance)
  }).1
}
