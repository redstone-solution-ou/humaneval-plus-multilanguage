#include <cstdint>
#include <stdexcept>
#include <vector>

/// Given a list of deposit and withdrawal operations on a bank account that
/// starts with a zero balance, detects whether the balance of the account
/// falls below zero at any point.
///
/// @param operations The operations in order: a positive value is a deposit,
///                   a negative value is a withdrawal.
/// @return true if the balance is below zero after any operation, false
///         otherwise.
///
/// Examples:
///   below_zero({1, 2, 3})     returns false
///   below_zero({1, 2, -4, 5}) returns true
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
