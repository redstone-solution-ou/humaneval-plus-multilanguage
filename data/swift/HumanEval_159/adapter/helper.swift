func check(_ c: Int, _ number: Int, _ need: Int, _ remaining: Int, _ expected: (Int, Int)) {
    let result = eat(number: number, need: need, remaining: remaining)
    if result.eaten != expected.0 || result.left != expected.1 {
        print("case \(c): got (\(result.eaten), \(result.left)), expected (\(expected.0), \(expected.1))")
        exit(1)
    }
}
