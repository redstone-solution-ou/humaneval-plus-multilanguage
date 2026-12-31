module Solution

let private isNumber (text: string) : bool =
    text |> String.forall (fun ch -> ch >= '0' && ch <= '9')

let private daysInMonth (month: int) : int =
    match month with
    | 2 -> 29
    | 4 | 6 | 9 | 11 -> 30
    | m when m >= 1 && m <= 12 -> 31
    | _ -> 0

/// Validates a given date string: returns true if the date is valid, otherwise false.
///
/// The date is valid if all of the following rules are satisfied:
/// 1. The date string is not empty.
/// 2. The number of days is not less than 1 or higher than 31 for months 1, 3, 5, 7, 8, 10, 12.
///    The number of days is not less than 1 or higher than 30 for months 4, 6, 9, 11.
///    The number of days is not less than 1 or higher than 29 for month 2.
/// 3. The month is not less than 1 or higher than 12.
/// 4. The date is in the format mm-dd-yyyy.
///
/// Examples:
///     validDate "03-11-2000" = true
///     validDate "15-01-2012" = false
///     validDate "04-0-2040" = false
///     validDate "06-04-2020" = true
///     validDate "06/04/2020" = false
let validDate (date: string) : bool =
    match date.Split('-') with
    | [| month; day; year |] when
        month.Length = 2
        && day.Length = 2
        && year.Length = 4
        && isNumber month
        && isNumber day
        && isNumber year
        ->
        let d = int day
        d >= 1 && d <= daysInMonth (int month)
    | _ -> false
