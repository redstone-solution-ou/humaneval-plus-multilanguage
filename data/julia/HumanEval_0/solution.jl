"""
    has_close_elements(numbers::Vector{Float64}, threshold::Float64) -> Bool

Check whether any two numbers in the vector `numbers` are closer to each other
than the given `threshold`.

# Examples
```jldoctest
julia> has_close_elements([1.0, 2.0, 3.0], 0.5)
false

julia> has_close_elements([1.0, 2.8, 3.0, 4.0, 5.0, 2.0], 0.3)
true
```
"""
function has_close_elements(numbers::Vector{Float64}, threshold::Float64)::Bool
    for i in eachindex(numbers)
        for j in (i + 1):lastindex(numbers)
            if abs(numbers[i] - numbers[j]) < threshold
                return true
            end
        end
    end
    return false
end
