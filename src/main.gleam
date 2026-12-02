import day1
import day2
import gleam/int
import gleam/io
import gleam/list
import gleam/string
import simplifile

pub fn main() -> Nil {
  let assert Ok(day1_input) = simplifile.read("./input/day1.txt")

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

  let assert Ok(day2_input) = simplifile.read("./input/day2.txt")

  io.print("Day2, Part 1: ")
  io.println(int.to_string(day2.part1(day2_input)))

  io.print("Day2, Part 2: ")
  io.println(int.to_string(day2.part2(day2_input)))

  Nil
}
