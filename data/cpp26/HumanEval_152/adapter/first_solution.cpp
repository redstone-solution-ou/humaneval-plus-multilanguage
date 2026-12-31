#include <algorithm>
#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// I think we all remember that feeling when the result of some long-awaited
/// event is finally known. The feelings and thoughts you have at that moment are
/// definitely worth noting down and comparing.
///
/// Your task is to determine if a person correctly guessed the results of a
/// number of matches. You are given two vectors, `game` (the scores) and `guess`
/// (the guesses), of equal length, where each index shows a match.
///
/// Return a vector of the same length denoting how far off each guess was. If
/// the person guessed correctly, the value is 0, and if not, the value is the
/// absolute difference between the guess and the score.
///
/// Examples:
///
///     compare({1, 2, 3, 4, 5, 1}, {1, 2, 3, 4, 2, -2})  // returns {0, 0, 0, 0, 3, 3}
///     compare({0, 5, 0, 0, 0, 4}, {4, 1, 1, 0, 0, -2})  // returns {4, 4, 1, 0, 0, 6}
std::vector<std::int64_t> compare(const std::vector<std::int64_t>& game, const std::vector<std::int64_t>& guess) {
    const std::size_t n = std::min(game.size(), guess.size());
    std::vector<std::int64_t> result;
    result.reserve(n);
    for (std::size_t i = 0; i < n; ++i) {
        result.push_back(game[i] > guess[i] ? game[i] - guess[i] : guess[i] - game[i]);
    }
    return result;
}
