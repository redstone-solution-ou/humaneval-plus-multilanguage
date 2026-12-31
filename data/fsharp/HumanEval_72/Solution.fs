module Solution

/// Returns true if the object q will fly, and false otherwise.
/// The object q will fly if it is balanced (it is a palindromic list) and the sum
/// of its elements is less than or equal to the maximum possible weight w.
///
/// Examples:
///
/// willItFly [1L; 2L] 5L = false
/// // 1 + 2 is less than the maximum possible weight, but it's unbalanced.
///
/// willItFly [3L; 2L; 3L] 1L = false
/// // It's balanced, but 3 + 2 + 3 is more than the maximum possible weight.
///
/// willItFly [3L; 2L; 3L] 9L = true
/// // 3 + 2 + 3 is less than the maximum possible weight, and it's balanced.
///
/// willItFly [3L] 5L = true
/// // 3 is less than the maximum possible weight, and it's balanced.
let willItFly (q: int64 list) (w: int64) : bool =
    List.sum q <= w && q = List.rev q
