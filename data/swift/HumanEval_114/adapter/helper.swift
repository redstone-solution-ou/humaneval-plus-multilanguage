func check(_ c: Int, _ nums: [Int], _ expected: Int) {
    let result = minSubArraySum(nums)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
