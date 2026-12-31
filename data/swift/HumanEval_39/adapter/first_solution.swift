/// Returns `a * b % m` without overflow. Requires `a < m` and `b < m`.
private func multiplyModulo(_ a: UInt64, _ b: UInt64, _ m: UInt64) -> UInt64 {
    let product = a.multipliedFullWidth(by: b)
    return m.dividingFullWidth((high: product.high, low: product.low)).remainder
}

/// Returns `base` raised to `exponent`, modulo `m`. Requires `m > 1`.
private func powerModulo(_ base: UInt64, _ exponent: UInt64, _ m: UInt64) -> UInt64 {
    var result: UInt64 = 1
    var factor = base % m
    var remaining = exponent
    while remaining > 0 {
        if remaining & 1 == 1 {
            result = multiplyModulo(result, factor, m)
        }
        factor = multiplyModulo(factor, factor, m)
        remaining >>= 1
    }
    return result
}

/// Deterministic Miller-Rabin primality test for 64-bit integers.
private func isPrime(_ value: Int) -> Bool {
    guard value >= 2 else { return false }
    let candidate = UInt64(value)
    let witnesses: [UInt64] = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37]

    for prime in witnesses where candidate % prime == 0 {
        return candidate == prime
    }

    let shift = (candidate - 1).trailingZeroBitCount
    let oddPart = (candidate - 1) >> UInt64(shift)

    for witness in witnesses {
        var x = powerModulo(witness, oddPart, candidate)
        if x == 1 || x == candidate - 1 { continue }

        var isComposite = true
        for _ in 1..<max(shift, 1) {
            x = multiplyModulo(x, x, candidate)
            if x == candidate - 1 {
                isComposite = false
                break
            }
        }
        if isComposite { return false }
    }
    return true
}

/// Returns the `n`-th number that is both a Fibonacci number and prime.
///
/// Positions are 1-based: `primeFib(1)` is the smallest such number.
///
/// ```swift
/// primeFib(1) // 2
/// primeFib(2) // 3
/// primeFib(3) // 5
/// primeFib(4) // 13
/// primeFib(5) // 89
/// ```
func primeFib(_ n: Int) -> Int {
    precondition(n >= 1, "n must be positive")
    var current = 1
    var next = 2
    var found = 0
    while true {
        if isPrime(current) {
            found += 1
            if found == n { return current }
        }
        (current, next) = (next, current + next)
    }
}
