"""
    mean_absolute_deviation(numbers::Vector{Float64})::Float64

For a given vector of numbers, calculate the Mean Absolute Deviation
around the mean of this dataset.

Mean Absolute Deviation is the average absolute difference between each
element and a centerpoint (the mean in this case):

    MAD = average | x - x_mean |

# Examples
```jldoctest
julia> mean_absolute_deviation([1.0, 2.0, 3.0, 4.0])
1.0
```
"""
function mean_absolute_deviation(numbers::Vector{Float64})::Float64
    n = length(numbers)
    center = sum(numbers) / n
    return sum(x -> abs(x - center), numbers) / n
end
