/// Returns a tuple with the sum and the product of all the integers in a slice.
///
/// The sum of an empty slice is 0 and its product is 1.
///
/// The final sum and product always fit in an `i64`, but an intermediate
/// product may not (for example, when a zero comes after large values).
///
/// # Examples
///
/// ```
/// assert_eq!(sum_product(&[]), (0, 1));
/// assert_eq!(sum_product(&[1, 2, 3, 4]), (10, 24));
/// ```
pub fn sum_product(numbers: &[i64]) -> (i64, i64) {
    // Wrapping arithmetic is exact modulo 2^64, so the final values are correct
    // whenever they fit in an i64, even if an intermediate value overflows.
    numbers.iter().fold((0, 1), |(sum, product): (i64, i64), &n| {
        (sum.wrapping_add(n), product.wrapping_mul(n))
    })
}
