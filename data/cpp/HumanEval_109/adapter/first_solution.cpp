#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// Determines whether an array can be sorted using only right shifts.
///
/// The array `arr` holds N integers in random order. The task is to determine
/// whether it is possible to get an array sorted in non-decreasing order by
/// performing the following operation on it any number of times (including
/// zero):
///
///   Right shift: move every element of the array by one position to the
///   right. The last element of the array moves to the starting position,
///   i.e. index 0.
///
/// @param arr The array to examine. Its elements are guaranteed to be unique.
/// @return `true` if the sorted array can be obtained by performing the above
///         operation, `false` otherwise. If the array is empty, returns `true`.
///
/// Examples:
///
///   move_one_ball({3, 4, 5, 1, 2}) == true
///   Explanation: by performing 2 right shift operations, non-decreasing order
///   can be achieved for the given array.
///
///   move_one_ball({3, 5, 4, 1, 2}) == false
///   Explanation: it is not possible to get non-decreasing order for the given
///   array by performing any number of right shift operations.
bool move_one_ball(const std::vector<std::int64_t>& arr) {
    // A rotation of a sorted array has at most one descent, counted cyclically.
    const std::size_t n = arr.size();
    int descents = 0;
    for (std::size_t i = 0; i < n; ++i) {
        if (arr[i] > arr[(i + 1) % n] && ++descents > 1) {
            return false;
        }
    }
    return true;
}
