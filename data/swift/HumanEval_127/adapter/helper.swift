func check(_ c: Int, _ interval1: (start: Int, end: Int), _ interval2: (start: Int, end: Int), _ expected: String) {
    let result = intersection(interval1, interval2)
    if result != expected {
        print("case \(c): got \(result.debugDescription), expected \(expected.debugDescription)")
        exit(1)
    }
}
