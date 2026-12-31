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
  failwith "not implemented"
