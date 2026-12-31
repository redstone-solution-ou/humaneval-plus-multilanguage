module Solution

/// Returns the median of the elements of a non-empty list.
/// The list is not necessarily sorted. When it has an even number of elements,
/// the median is the mean of the two middle elements in sorted order.
///
/// Examples:
///   median [3.0; 1.0; 2.0; 4.0; 5.0] = 3.0
///   median [-10.0; 4.0; 6.0; 1000.0; 10.0; 20.0] = 8.0
let median (values: float list) : float =
    let sorted = values |> List.toArray |> Array.sort
    let mid = sorted.Length / 2

    if sorted.Length % 2 = 1 then
        sorted[mid]
    else
        (sorted[mid - 1] + sorted[mid]) / 2.0
