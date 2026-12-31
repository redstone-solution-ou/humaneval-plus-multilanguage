# Trial division by 2 and by the odd numbers up to the square root of `n`.
function is_prime(n::Int)::Bool
    n < 2 && return false
    n < 4 && return true
    iseven(n) && return false
    d = 3
    while d <= n ÷ d
        n % d == 0 && return false
        d += 2
    end
    return true
end

"""
    largest_prime_digit_sum(numbers::Vector{Int}) -> Int

Find the largest prime number in `numbers` and return the sum of its decimal digits.

`numbers` may contain duplicates, zeros and negative integers, and it always
contains at least one prime.

# Examples
```jldoctest
julia> largest_prime_digit_sum([0, 3, 2, 1, 3, 5, 7, 4, 5, 5, 5, 2, 181, 32, 4, 32, 3, 2, 32, 324, 4, 3])
10

julia> largest_prime_digit_sum([1, 0, 1, 8, 2, 4597, 2, 1, 3, 40, 1, 2, 1, 2, 4, 2, 5, 1])
25

julia> largest_prime_digit_sum([1, 3, 1, 32, 5107, 34, 83278, 109, 163, 23, 2323, 32, 30, 1, 9, 3])
13

julia> largest_prime_digit_sum([0, 724, 32, 71, 99, 32, 6, 0, 5, 91, 83, 0, 5, 6])
11

julia> largest_prime_digit_sum([0, 81, 12, 3, 1, 21])
3

julia> largest_prime_digit_sum([0, 8, 1, 2, 1, 7])
7
```
"""
function largest_prime_digit_sum(numbers::Vector{Int})::Int
    largest = 0
    for n in numbers
        if n > largest && is_prime(n)
            largest = n
        end
    end
    return sum(digits(largest))
end
