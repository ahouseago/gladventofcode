import gleeunit
import gleeunit/should
import year2026/day04

pub fn main() {
  gleeunit.main()
}

pub fn get_repitition_test() {
  day04.get_repitition("r", 2) |> should.equal("rr")
  day04.get_repitition("rg", 2) |> should.equal("rg")
  day04.get_repitition("rgb", 4) |> should.equal("rgbr")
  day04.get_repitition("rgb", 7) |> should.equal("rgbrgbr")
  day04.get_repitition("rg", 7) |> should.equal("rgrgrgr")
  day04.get_repitition("rgbr", 8) |> should.equal("rgbrrgbr")
}

pub fn unknown_options_test() {
  day04.unknown_options("hello")
  |> should.equal([
    "hellor",
    "helloo",
    "helloy",
    "hellog",
    "hellob",
    "hellov",
  ])
}

pub fn compare_test() {
  day04.compare("abc", "abc") |> should.be_true()
  day04.compare("abc", "?bc") |> should.be_true()
  day04.compare("abc", "a?c") |> should.be_true()
  day04.compare("abc", "ab?") |> should.be_true()
  day04.compare("abc", "??c") |> should.be_true()
  day04.compare("abc", "?b?") |> should.be_true()
  day04.compare("abc", "a??") |> should.be_true()
  day04.compare("abc", "???") |> should.be_true()

  day04.compare("abc", "abcd") |> should.be_false()
  day04.compare("abc", "ab") |> should.be_false()
  day04.compare("abc", "abc?") |> should.be_false()
  day04.compare("", "abcd") |> should.be_false()
  day04.compare("abc", "") |> should.be_false()
  day04.compare("a", "abcd") |> should.be_false()
}
