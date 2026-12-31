"""
    valid_date(date::AbstractString) -> Bool

Validate a date string: return `true` if `date` is a valid date, and `false` otherwise.

The date is valid if all of the following rules are satisfied:

1. The date string is not empty.
2. The day is between 1 and 31 for months 1, 3, 5, 7, 8, 10 and 12, between 1 and 30
   for months 4, 6, 9 and 11, and between 1 and 29 for month 2 (whatever the year).
3. The month is between 1 and 12.
4. The date has exactly the format `mm-dd-yyyy`: two digits, two digits and four digits,
   separated by hyphens.

# Examples
```jldoctest
julia> valid_date("03-11-2000")
true

julia> valid_date("15-01-2012")
false

julia> valid_date("04-0-2040")
false

julia> valid_date("06-04-2020")
true

julia> valid_date("06/04/2020")
false
```
"""
function valid_date(date::AbstractString)::Bool
    m = match(r"\A([0-9]{2})-([0-9]{2})-[0-9]{4}\z", date)
    m === nothing && return false
    month = parse(Int, m[1])
    day = parse(Int, m[2])
    1 <= month <= 12 || return false
    max_day = month == 2 ? 29 : month in (4, 6, 9, 11) ? 30 : 31
    return 1 <= day <= max_day
end
