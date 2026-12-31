import Foundation

/// Evaluates the polynomial with coefficients `xs` at the point `x`.
///
/// Returns `xs[0] + xs[1] * x + xs[2] * x^2 + ... + xs[n] * x^n`.
func poly(_ xs: [Double], _ x: Double) -> Double {
    var sum = 0.0
    for (i, coefficient) in xs.enumerated() {
        sum += coefficient * pow(x, Double(i))
    }
    return sum
}

/// Finds a zero of a polynomial, that is, a value `x` such that `poly(xs, x)` is 0.
///
/// Only one zero is returned, even if the polynomial has several.
///
/// ```swift
/// // f(x) = 1 + 2x
/// (findZero([1, 2]) * 100).rounded() / 100  // -0.5
///
/// // (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
/// (findZero([-6, 11, -6, 1]) * 100).rounded() / 100  // 1.0
/// ```
///
/// - Parameter xs: The coefficients of the polynomial, starting with the constant term.
///   The array has an even number of coefficients and its last coefficient
///   (the one of the highest power) is not zero, which guarantees that a zero exists.
/// - Returns: A value `x` at which the polynomial is zero.
func findZero(_ xs: [Double]) -> Double {
    // The best point seen so far, by the residual |poly(xs, x)|.
    var best = 0.0
    var bestResidual = Double.infinity
    func consider(_ x: Double) {
        guard x.isFinite else { return }
        let residual = abs(poly(xs, x))
        if residual < bestResidual {
            best = x
            bestResidual = residual
        }
    }

    // Horner evaluation, used for the signs.
    func horner(_ cs: [Double], _ x: Double) -> Double {
        var acc = 0.0
        for c in cs.reversed() {
            acc = acc * x + c
        }
        return acc
    }

    // Bisects cs on [lo, hi], where cs has opposite signs at the two ends.
    func bisect(_ cs: [Double], _ lo: Double, _ hi: Double) -> Double {
        var begin = lo
        var end = hi
        let beginPositive = horner(cs, begin) > 0
        while true {
            let middle = begin + (end - begin) / 2
            guard middle > begin && middle < end else { break }
            let value = horner(cs, middle)
            if value == 0 { return middle }
            if (value > 0) == beginPositive {
                begin = middle
            } else {
                end = middle
            }
        }
        return abs(horner(cs, begin)) <= abs(horner(cs, end)) ? begin : end
    }

    // All the real roots of cs, in increasing order: the roots of the derivative
    // split the line into intervals on which cs is monotonic.
    func realRoots(_ coefficients: [Double]) -> [Double] {
        var cs = coefficients
        while let last = cs.last, last == 0 { cs.removeLast() }
        if cs.count <= 1 { return [] }
        if cs.count == 2 { return [-cs[0] / cs[1]] }
        let leading = cs[cs.count - 1]
        var bound = 0.0
        for c in cs.dropLast() { bound = max(bound, abs(c / leading)) }
        bound += 1
        var derivative: [Double] = []
        for i in 1..<cs.count { derivative.append(cs[i] * Double(i)) }
        let critical = realRoots(derivative).filter { $0 > -bound && $0 < bound }
        let points = [-bound] + critical + [bound]
        var roots: [Double] = []
        for i in 0..<points.count {
            let value = horner(cs, points[i])
            if value == 0 {
                roots.append(points[i])
            } else if i > 0 && i < points.count - 1 && abs(value) < 1e-6 {
                // A root of even multiplicity, up to rounding.
                roots.append(points[i])
            }
            if i + 1 < points.count {
                let next = horner(cs, points[i + 1])
                if (value > 0 && next < 0) || (value < 0 && next > 0) {
                    roots.append(bisect(cs, points[i], points[i + 1]))
                }
            }
        }
        return roots.sorted()
    }

    for root in realRoots(xs) {
        consider(root)
        // The neighbours: the sum of poly rounds in another way than Horner.
        consider(root.nextUp)
        consider(root.nextDown)
    }
    return best
}
