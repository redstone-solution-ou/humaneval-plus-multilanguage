/// A minimal arbitrary-precision unsigned integer, for the intermediate values.
private struct BigUInt {
    /// Little-endian limbs, without leading zero limbs (zero is an empty array).
    var limbs: [UInt32]

    init(limbs: [UInt32]) {
        self.limbs = limbs
        while self.limbs.last == 0 {
            self.limbs.removeLast()
        }
    }

    init(_ value: Int) {
        let bits = UInt64(value)
        self.init(limbs: [UInt32(truncatingIfNeeded: bits), UInt32(truncatingIfNeeded: bits >> 32)])
    }

    var isZero: Bool { limbs.isEmpty }
    var isOne: Bool { limbs == [1] }

    /// The value modulo 2^64, as a two's complement `Int`.
    var wrappedInt: Int {
        var bits: UInt64 = 0
        if limbs.count > 0 { bits |= UInt64(limbs[0]) }
        if limbs.count > 1 { bits |= UInt64(limbs[1]) << 32 }
        return Int(truncatingIfNeeded: bits)
    }

    func isLess(than other: BigUInt) -> Bool {
        if limbs.count != other.limbs.count {
            return limbs.count < other.limbs.count
        }
        var i = limbs.count - 1
        while i >= 0 {
            if limbs[i] != other.limbs[i] {
                return limbs[i] < other.limbs[i]
            }
            i -= 1
        }
        return false
    }

    func multiplied(by other: BigUInt) -> BigUInt {
        if isZero || other.isZero { return BigUInt(limbs: []) }
        var result = [UInt32](repeating: 0, count: limbs.count + other.limbs.count)
        for i in 0..<limbs.count {
            let factor = UInt64(limbs[i])
            var carry: UInt64 = 0
            for j in 0..<other.limbs.count {
                let current = factor * UInt64(other.limbs[j]) + UInt64(result[i + j]) + carry
                result[i + j] = UInt32(truncatingIfNeeded: current)
                carry = current >> 32
            }
            result[i + other.limbs.count] = UInt32(truncatingIfNeeded: carry)
        }
        return BigUInt(limbs: result)
    }

    /// Subtracts `other`, which must not be larger than `self`.
    mutating func subtract(_ other: BigUInt) {
        var borrow: Int64 = 0
        for i in 0..<limbs.count {
            var difference = Int64(limbs[i]) - borrow
            if i < other.limbs.count {
                difference -= Int64(other.limbs[i])
            }
            borrow = difference < 0 ? 1 : 0
            limbs[i] = UInt32(truncatingIfNeeded: difference)
        }
        while limbs.last == 0 {
            limbs.removeLast()
        }
    }

    /// Replaces the value with `2 * value + bit`.
    mutating func shiftIn(_ bit: UInt32) {
        var carry = bit
        for i in 0..<limbs.count {
            let next = limbs[i] >> 31
            limbs[i] = (limbs[i] << 1) | carry
            carry = next
        }
        if carry != 0 {
            limbs.append(carry)
        }
    }

    func divided(by divisor: BigUInt) -> BigUInt {
        precondition(!divisor.isZero, "division by zero")
        if isLess(than: divisor) { return BigUInt(limbs: []) }

        var quotient = [UInt32](repeating: 0, count: limbs.count)
        if divisor.limbs.count == 1 {
            let d = UInt64(divisor.limbs[0])
            var remainder: UInt64 = 0
            for i in stride(from: limbs.count - 1, through: 0, by: -1) {
                let current = (remainder << 32) | UInt64(limbs[i])
                quotient[i] = UInt32(truncatingIfNeeded: current / d)
                remainder = current % d
            }
            return BigUInt(limbs: quotient)
        }

        var remainder = BigUInt(limbs: [])
        for i in stride(from: limbs.count - 1, through: 0, by: -1) {
            for shift in stride(from: 31, through: 0, by: -1) {
                remainder.shiftIn((limbs[i] >> UInt32(shift)) & 1)
                if !remainder.isLess(than: divisor) {
                    remainder.subtract(divisor)
                    quotient[i] |= UInt32(1) << UInt32(shift)
                }
            }
        }
        return BigUInt(limbs: quotient)
    }

    func raised(to exponent: BigUInt) -> BigUInt {
        if exponent.isZero { return BigUInt(1) }
        if isZero || isOne { return self }
        precondition(exponent.limbs.count == 1, "exponent too large")
        var remaining = exponent.limbs[0]
        var base = self
        var result = BigUInt(1)
        while true {
            if remaining & 1 == 1 {
                result = result.multiplied(by: base)
            }
            remaining >>= 1
            if remaining == 0 { return result }
            base = base.multiplied(by: base)
        }
    }
}

/// Builds an algebraic expression from a list of operators and a list of operands,
/// and returns the value of this expression.
///
/// The operator `operators[i]` stands between `operands[i]` and `operands[i + 1]`.
///
/// The basic algebra operations:
/// - Addition (`+`)
/// - Subtraction (`-`)
/// - Multiplication (`*`)
/// - Floor division (`//`)
/// - Exponentiation (`**`)
///
/// The usual precedence applies: `**` binds tightest and is right-associative, then come
/// `*` and `//`, then `+` and `-`, which are all left-associative.
///
/// Example:
/// ```swift
/// doAlgebra(operators: ["+", "*", "-"], operands: [2, 3, 4, 5])
/// // 2 + 3 * 4 - 5 => 9
/// ```
///
/// - Note: The number of operators is equal to the number of operands minus one.
///   `operands` holds non-negative integers. There is at least one operator, and there are
///   at least two operands. The final result fits in an `Int`, but intermediate values
///   may be larger than `Int.max`, and the result must still be exact.
func doAlgebra(operators: [String], operands: [Int]) -> Int {
    var index = 0

    func parsePower() -> BigUInt {
        let base = BigUInt(operands[index])
        if index < operators.count && operators[index] == "**" {
            index += 1
            let exponent = parsePower()
            return base.raised(to: exponent)
        }
        return base
    }

    func parseTerm() -> BigUInt {
        var value = parsePower()
        while index < operators.count && (operators[index] == "*" || operators[index] == "//") {
            let symbol = operators[index]
            index += 1
            let right = parsePower()
            value = symbol == "*" ? value.multiplied(by: right) : value.divided(by: right)
        }
        return value
    }

    // The final result fits in an Int, so the sum of the terms modulo 2^64 is exact.
    var total = parseTerm().wrappedInt
    while index < operators.count {
        let symbol = operators[index]
        index += 1
        let term = parseTerm().wrappedInt
        switch symbol {
        case "+":
            total = total &+ term
        case "-":
            total = total &- term
        default:
            preconditionFailure("unknown operator: \(symbol)")
        }
    }
    return total
}
