# Lowercase characters whose full uppercase mapping has several characters.
const SPECIAL_UPPERCASE = Dict{Char,String}(
    '\u00DF' => "SS",
    '\u0149' => "\u02BCN",
    '\u01F0' => "J\u030C",
    '\u0390' => "\u0399\u0308\u0301",
    '\u03B0' => "\u03A5\u0308\u0301",
    '\u0587' => "\u0535\u0552",
    '\u1E96' => "H\u0331",
    '\u1E97' => "T\u0308",
    '\u1E98' => "W\u030A",
    '\u1E99' => "Y\u030A",
    '\u1E9A' => "A\u02BE",
    '\u1F50' => "\u03A5\u0313",
    '\u1F52' => "\u03A5\u0313\u0300",
    '\u1F54' => "\u03A5\u0313\u0301",
    '\u1F56' => "\u03A5\u0313\u0342",
    '\u1FB2' => "\u1FBA\u0399",
    '\u1FB3' => "\u0391\u0399",
    '\u1FB4' => "\u0386\u0399",
    '\u1FB6' => "\u0391\u0342",
    '\u1FB7' => "\u0391\u0342\u0399",
    '\u1FC2' => "\u1FCA\u0399",
    '\u1FC3' => "\u0397\u0399",
    '\u1FC4' => "\u0389\u0399",
    '\u1FC6' => "\u0397\u0342",
    '\u1FC7' => "\u0397\u0342\u0399",
    '\u1FD2' => "\u0399\u0308\u0300",
    '\u1FD3' => "\u0399\u0308\u0301",
    '\u1FD6' => "\u0399\u0342",
    '\u1FD7' => "\u0399\u0308\u0342",
    '\u1FE2' => "\u03A5\u0308\u0300",
    '\u1FE3' => "\u03A5\u0308\u0301",
    '\u1FE4' => "\u03A1\u0313",
    '\u1FE6' => "\u03A5\u0342",
    '\u1FE7' => "\u03A5\u0308\u0342",
    '\u1FF2' => "\u1FFA\u0399",
    '\u1FF3' => "\u03A9\u0399",
    '\u1FF4' => "\u038F\u0399",
    '\u1FF6' => "\u03A9\u0342",
    '\u1FF7' => "\u03A9\u0342\u0399",
    '\uFB00' => "FF",
    '\uFB01' => "FI",
    '\uFB02' => "FL",
    '\uFB03' => "FFI",
    '\uFB04' => "FFL",
    '\uFB05' => "ST",
    '\uFB06' => "ST",
    '\uFB13' => "\u0544\u0546",
    '\uFB14' => "\u0544\u0535",
    '\uFB15' => "\u0544\u053B",
    '\uFB16' => "\u054E\u0546",
    '\uFB17' => "\u0544\u053D",
)

# Greek letters with breathing marks and an iota subscript: the uppercase is the capital
# letter with the same marks, then a capital iota.
for (lower, upper) in (('\u1F80', '\u1F08'), ('\u1F90', '\u1F28'), ('\u1FA0', '\u1F68'))
    for k in 0:7
        SPECIAL_UPPERCASE[lower + k] = string(upper + k, '\u0399')
    end
end

is_cased(c::Char) = occursin(r"\p{Cased}", string(c))
is_case_ignorable(c::Char) = occursin(r"\p{Case_Ignorable}", string(c))

# The Final_Sigma condition of Unicode for the character at index i.
function is_final_sigma(chars::Vector{Char}, i::Int)
    before = findprev(!is_case_ignorable, chars, i - 1)
    (before === nothing || !is_cased(chars[before])) && return false
    after = findnext(!is_case_ignorable, chars, i + 1)
    return after === nothing || !is_cased(chars[after])
end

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
    chars = collect(Char, s)
    io = IOBuffer()
    for (i, c) in enumerate(chars)
        if haskey(SPECIAL_UPPERCASE, c)
            print(io, SPECIAL_UPPERCASE[c])
        elseif c == '\u0130'
            print(io, "i\u0307")
        elseif c == '\u03A3'
            print(io, is_final_sigma(chars, i) ? '\u03C2' : '\u03C3')
        elseif isuppercase(c)
            print(io, lowercase(c))
        elseif islowercase(c)
            print(io, uppercase(c))
        else
            print(io, c)
        end
    end
    return String(take!(io))
end
