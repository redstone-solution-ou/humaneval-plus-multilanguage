#include <cstdint>
#include <stdexcept>
#include <vector>

/// Determines whether `arr` can be sorted in non-decreasing order using only
/// right shift operations.
///
/// We have a vector `arr` of N integers arr[0], arr[1], ..., arr[N - 1], in
/// random order. You are allowed to perform the right shift operation any
/// number of times (including zero).
///
/// One right shift operation moves every element of the vector by one position
/// to the right. The last element of the vector moves to the starting position,
/// i.e. index 0.
///
/// Returns true if the sorted vector can be obtained by performing the above
/// operation, and false otherwise. If the given vector is empty, returns true.
///
/// Note: the given vector is guaranteed to have unique elements.
///
/// Examples:
///
///     move_one_ball({3, 4, 5, 1, 2}) == true
///     Explanation: by performing 2 right shift operations, non-decreasing
///     order can be achieved for the given vector.
///
///     move_one_ball({3, 5, 4, 1, 2}) == false
///     Explanation: it is not possible to get non-decreasing order for the
///     given vector by performing any number of right shift operations.
bool move_one_ball(const std::vector<std::int64_t>& arr) {
    throw std::logic_error("not implemented");
}
