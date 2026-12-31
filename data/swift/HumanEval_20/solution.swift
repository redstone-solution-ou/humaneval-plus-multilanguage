/// From a supplied array of numbers (of length at least two), selects the two that are
/// the closest to each other and returns them in order (smaller number, larger number).
///
///     findClosestElements([1.0, 2.0, 3.0, 4.0, 5.0, 2.2])
///     // (2.0, 2.2)
///     findClosestElements([1.0, 2.0, 3.0, 4.0, 5.0, 2.0])
///     // (2.0, 2.0)
func findClosestElements(_ numbers: [Double]) -> (Double, Double) {
    precondition(numbers.count >= 2, "numbers must hold at least two elements")
    let sorted = numbers.sorted()
    var closest = (sorted[0], sorted[1])
    for (smaller, larger) in zip(sorted, sorted.dropFirst()) {
        if larger - smaller < closest.1 - closest.0 {
            closest = (smaller, larger)
        }
    }
    return closest
}
