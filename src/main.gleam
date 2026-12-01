import day1/day1
import gleam/int
import gleam/io
import gleam/list
import gleam/string
import simplifile

pub fn main() -> Nil {
  let assert Ok(day1_input) = simplifile.read("./input/day1_part1.txt")

  let day1_input =
    day1_input
    |> string.trim
    |> string.split(on: "\n")
    |> list.map(fn(x) {
      let assert Ok(value) = int.parse(x)
      value
    })

  io.print("Day 1, Part 1: ")
  io.println(int.to_string(day1.run(day1_input)))

  Nil
}
