#include <cstdint>
#include <stdexcept>
#include <vector>

/// Detects whether the balance of a bank account ever falls below zero.
///
/// The account starts with a balance of zero, and `operations` lists the
/// deposits (positive values) and withdrawals (negative values) in the order
/// in which they are applied.
///
/// Returns `true` if the balance is below zero after any of the operations,
/// and `false` otherwise.
///
/// Examples:
///   below_zero({1, 2, 3})      // returns false
///   below_zero({1, 2, -4, 5})  // returns true
bool below_zero(const std::vector<std::int64_t>& operations) {
    std::int64_t balance = 0;
    for (const std::int64_t operation : operations) {
        balance += operation;
        if (balance < 0) {
            return true;
        }
    }
    return false;
}
