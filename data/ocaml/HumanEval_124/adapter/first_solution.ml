let is_digit c = c >= '0' && c <= '9'

(* Whether [s] has the shape mm-dd-yyyy, with a digit for each letter. *)
let has_date_format s =
  let matches i c = if i = 2 || i = 5 then c = '-' else is_digit c in
  String.length s = 10
  && Seq.for_all (fun (i, c) -> matches i c) (String.to_seqi s)

(* The highest day of a month, or 0 if there is no such month. *)
let max_day = function
  | 1 | 3 | 5 | 7 | 8 | 10 | 12 -> 31
  | 4 | 6 | 9 | 11 -> 30
  | 2 -> 29
  | _ -> 0

(** [valid_date date] validates the date string [date]: it is [true] if the
    date is valid, and [false] otherwise.

    The date is valid if all of the following rules are satisfied:
    + The date string is not empty.
    + The number of days is not less than 1 or higher than 31 for months
      1, 3, 5, 7, 8, 10, 12. The number of days is not less than 1 or higher
      than 30 for months 4, 6, 9, 11. The number of days is not less than 1
      or higher than 29 for month 2.
    + The month is not less than 1 or higher than 12.
    + The date is in the format mm-dd-yyyy.

    Examples:
    - [valid_date "03-11-2000"] is [true]
    - [valid_date "15-01-2012"] is [false]
    - [valid_date "04-0-2040"] is [false]
    - [valid_date "06-04-2020"] is [true]
    - [valid_date "06/04/2020"] is [false] *)
let valid_date (date : string) : bool =
  has_date_format date
  &&
  let two_digits pos =
    let digit i = Char.code date.[i] - Char.code '0' in
    (10 * digit pos) + digit (pos + 1)
  in
  let month = two_digits 0 and day = two_digits 3 in
  day >= 1 && day <= max_day month
