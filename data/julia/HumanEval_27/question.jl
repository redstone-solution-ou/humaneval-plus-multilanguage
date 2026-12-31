"""
    flip_case(s::AbstractString)::String

Return a copy of `s` with each lowercase character converted to uppercase and each
uppercase character converted to lowercase. All other characters, including titlecase
characters such as 'ǅ', stay unchanged.

The string may hold non-ASCII text. A character is a Unicode code point (a `Char`), not a
byte or a UTF-16 unit. The conversions are the full, locale-independent case mappings of
Unicode (including the unconditional ones of `SpecialCasing.txt`), so:

- one character can become several: 'ß' becomes "SS", 'ﬁ' becomes "FI", and 'İ' becomes
  'i' followed by the combining dot U+0307;
- 'Σ' becomes 'ς' at the end of a word (the Unicode `Final_Sigma` condition, evaluated on
  the original string `s`), and 'σ' elsewhere.

The result is not normalized.

# Examples
```jldoctest
julia> flip_case("Hello")
"hELLO"

julia> flip_case("Straße")
"sTRASSE"
```
"""
function flip_case(s::AbstractString)::String
    error("not implemented")
end
