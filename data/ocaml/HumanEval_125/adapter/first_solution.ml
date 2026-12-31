(** The result of {!split_words}: either the words of the text, or a number of
    letters when the text has no separator. *)
type split_result =
  | Words of string list
  | Count of int

let is_space = function
  | ' ' | '\t' | '\n' | '\011' | '\012' | '\r' -> true
  | _ -> false

(* The non-empty parts of [s] between the characters that satisfy [is_sep]. *)
let split_on is_sep s =
  let add start stop acc =
    if stop > start then String.sub s start (stop - start) :: acc else acc
  in
  let n = String.length s in
  let rec go start i acc =
    if i = n then List.rev (add start i acc)
    else if is_sep s.[i] then go (i + 1) (i + 1) (add start i acc)
    else go start (i + 1) acc
  in
  go 0 0 []

let has_odd_order c =
  c >= 'a' && c <= 'z' && (Char.code c - Char.code 'a') mod 2 = 1

(** [split_words txt] splits a string of words.

    - If [txt] contains a space [' '], the result is [Words ws], where [ws] are
      the words of [txt] split on whitespace (spaces, tabs and line breaks).
    - Otherwise, if [txt] contains a comma [','], the result is [Words ws],
      where [ws] are the words of [txt] split on commas (any whitespace also
      separates words here).
    - Otherwise, the result is [Count n], where [n] is the number of lower-case
      letters of [txt] with an odd order in the alphabet: ['a'] has order 0,
      ['b'] has order 1, ... ['z'] has order 25.

    Consecutive separators count as one, and separators at the start or at the
    end are ignored, so [ws] never contains an empty string.

    Examples:
    - [split_words "Hello world!" = Words ["Hello"; "world!"]]
    - [split_words "Hello,world!" = Words ["Hello"; "world!"]]
    - [split_words "abcdef" = Count 3] *)
let split_words (txt : string) : split_result =
  if String.contains txt ' ' then Words (split_on is_space txt)
  else if String.contains txt ',' then
    Words (split_on (fun c -> c = ',' || is_space c) txt)
  else
    Count
      (String.fold_left
         (fun n c -> if has_odd_order c then n + 1 else n)
         0 txt)
