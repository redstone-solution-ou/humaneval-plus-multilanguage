let value_of_word = function
  | "zero" -> 0
  | "one" -> 1
  | "two" -> 2
  | "three" -> 3
  | "four" -> 4
  | "five" -> 5
  | "six" -> 6
  | "seven" -> 7
  | "eight" -> 8
  | "nine" -> 9
  | word -> invalid_arg ("sort_numbers: invalid number word: " ^ word)

(** [sort_numbers numbers] takes a space-delimited string of number words from
    ["zero"] to ["nine"] and returns the string with the words sorted from the
    smallest number to the largest.

    The valid words are ["zero"], ["one"], ["two"], ["three"], ["four"],
    ["five"], ["six"], ["seven"], ["eight"] and ["nine"].

    {[
      sort_numbers "three one five" = "one three five"
    ]} *)
let sort_numbers (numbers : string) : string =
  String.split_on_char ' ' numbers
  |> List.filter (fun word -> word <> "")
  |> List.stable_sort (fun a b ->
         Int.compare (value_of_word a) (value_of_word b))
  |> String.concat " "
