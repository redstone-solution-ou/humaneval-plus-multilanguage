#include <algorithm>
#include <functional>
#include <ranges>
#include <vector>

/// Returns true if the object `q` will fly, and false otherwise.
///
/// The object `q` will fly if it is balanced (its elements form a palindrome)
/// and the sum of its elements is less than or equal to the maximum possible
/// weight `w`.
///
/// Examples:
///
///     will_it_fly({1, 2}, 5) == false
///     // 1+2 is less than the maximum possible weight, but it's unbalanced.
///
///     will_it_fly({3, 2, 3}, 1) == false
///     // it's balanced, but 3+2+3 is more than the maximum possible weight.
///
///     will_it_fly({3, 2, 3}, 9) == true
///     // 3+2+3 is less than the maximum possible weight, and it's balanced.
///
///     will_it_fly({3}, 5) == true
///     // 3 is less than the maximum possible weight, and it's balanced.
bool will_it_fly(const std::vector<double>& q, double w) {
    const bool balanced = std::ranges::equal(q, q | std::views::reverse);
    return balanced && std::ranges::fold_left(q, 0.0, std::plus<>{}) <= w;
}
