import gleeunit
import gleeunit/should
import year2025/day02.{next_even_digit}

pub fn main() {
  gleeunit.main()
}

// gleeunit test functions end in `_test`
pub fn hello_world_test() {
  1
  |> should.equal(1)
}

pub fn next_even_digit_test() {
  next_even_digit(1234)
  |> should.equal(1234)

  next_even_digit(1235)
  |> should.equal(1235)

  next_even_digit(999)
  |> should.equal(1000)

  next_even_digit(0)
  |> should.equal(10)

  next_even_digit(2)
  |> should.equal(10)

  next_even_digit(13_579)
  |> should.equal(100_000)

  next_even_digit(123)
  |> should.equal(1000)
}

// pub fn split_double_test() {
//   day02.split_double(1212)
//   |> should.equal(1212)
//
//   day02.split_double(9999)
//   |> should.equal(9999)
//
//   day02.split_double(12_345_678)
//   |> should.equal(12_341_234)
// }
//
// pub fn combined_test() {
//   day02.split_double(day02.next_even_digit(12_345))
//   |> should.equal(100_100)
//
//   day02.split_double(day02.next_even_digit(123_456))
//   |> should.equal(123_123)
// }

pub fn next_double_test() {
  day02.next_double(1212)
  |> should.equal("1313")

  day02.next_double(123)
  |> should.equal("1010")

  day02.next_double(9999)
  |> should.equal("100100")

  day02.next_double(9996)
  |> should.equal("9999")

  day02.next_double(557_930)
  |> should.equal("558558")

  day02.next_double(90_123)
  |> should.equal("100100")
}

pub fn factors_test() {
  day02.factors_gt1(12)
  |> should.equal([2, 3, 4, 6])

  day02.factors_gt1(28)
  |> should.equal([2, 4, 7, 14])

  day02.factors_gt1(13)
  |> should.equal([])
}

pub fn next_repeated_id_test() {
  day02.next_repeated_id(1212)
  |> should.equal("1313")

  day02.next_repeated_id(123)
  |> should.equal("222")

  day02.next_repeated_id(223)
  |> should.equal("333")

  day02.next_repeated_id(9999)
  |> should.equal("100100")

  day02.next_repeated_id(9996)
  |> should.equal("9999")

  day02.next_repeated_id(109_109)
  |> should.equal("110110")

  day02.next_repeated_id(524_930)
  |> should.equal("525252")

  day02.next_repeated_id(557_930)
  |> should.equal("558558")

  day02.next_repeated_id(90_123)
  |> should.equal("99999")

  day02.next_repeated_id(99_999)
  |> should.equal("100100")

  day02.next_repeated_id(12_345_678)
  |> should.equal("12351235")

  day02.next_repeated_id(87_654_321)
  |> should.equal("87658765")

  day02.next_repeated_id(43_344_335)
  |> should.equal("43354335")

  day02.next_repeated_id(43_354_335)
  |> should.equal("43364336")

  day02.next_repeated_id(49_994_999)
  |> should.equal("50005000")

  day02.next_repeated_id(50_005_000)
  |> should.equal("50015001")
}
