func check(_ c: Int, _ arr: [Int], _ expected: Int?) {
    let result = prodSigns(arr)
    if result != expected {
        let got = result.map { String($0) } ?? "nil"
        let want = expected.map { String($0) } ?? "nil"
        print("case \(c): got \(got), expected \(want)")
        exit(1)
    }
}
