module Solution

/// Returns true if two elements at distinct positions in the list sum to the target.
let rec private hasPairWithSum (target: int64) (numbers: int64 list) : bool =
    match numbers with
    | [] -> false
    | x :: rest -> List.contains (target - x) rest || hasPairWithSum target rest

/// Returns true if there are three elements at distinct positions in the list
/// that sum to zero, and false otherwise.
/// The same value may be used more than once if it occurs more than once in the list.
///
/// Examples:
///
/// > triplesSumToZero [1L; 3L; 5L; 0L]
/// false
/// > triplesSumToZero [1L; 3L; -2L; 1L]
/// true
/// > triplesSumToZero [1L; 2L; 3L; 7L]
/// false
/// > triplesSumToZero [2L; 4L; -5L; 3L; 9L; 7L]
/// true
/// > triplesSumToZero [1L]
/// false
let triplesSumToZero (numbers: int64 list) : bool =
    let rec search remaining =
        match remaining with
        | [] -> false
        | x :: rest -> hasPairWithSum (-x) rest || search rest

    search numbers
