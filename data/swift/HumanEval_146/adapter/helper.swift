func check(_ c: Int, _ nums: [Int], _ expected: Int) {
    let result = specialFilter(nums)
    if result != expected {
        print("case \(c): specialFilter(\(nums)) returned \(result), expected \(expected)")
        exit(1)
    }
}
