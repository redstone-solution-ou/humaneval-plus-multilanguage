"""
    hex_key(num::AbstractString) -> Int

Count the hexadecimal digits of `num` that are prime.

`num` is a hexadecimal number given as a string. A prime number is a natural
number greater than 1 that is not a product of two smaller natural numbers:
2, 3, 5, 7, 11, 13, 17, ...

The hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F, so
the digits to count are 2, 3, 5, 7, B (decimal 11) and D (decimal 13).

You may assume that the input is always a correct hexadecimal number or an
empty string, and that the symbols A, B, C, D, E, F are always uppercase.

# Examples
```jldoctest
julia> hex_key("AB")
1

julia> hex_key("1077E")
2

julia> hex_key("ABED1A33")
4

julia> hex_key("123456789ABCDEF0")
6

julia> hex_key("2020")
2
```
"""
function hex_key(num::AbstractString)::Int
    return count(in("2357BD"), num)
end
