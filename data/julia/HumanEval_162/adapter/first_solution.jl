# Rotation amounts for each of the 64 MD5 steps.
const MD5_SHIFTS = vcat(
    repeat([7, 12, 17, 22], 4),
    repeat([5, 9, 14, 20], 4),
    repeat([4, 11, 16, 23], 4),
    repeat([6, 10, 15, 21], 4),
)

# Additive constants for each of the 64 MD5 steps.
const MD5_CONSTANTS = UInt32[floor(UInt32, abs(sin(Float64(i))) * 2.0^32) for i in 1:64]

# Pad a message to a multiple of 64 bytes, as MD5 requires.
function md5_pad(data::Vector{UInt8})::Vector{UInt8}
    message = copy(data)
    bit_length = UInt64(length(data)) * UInt64(8)
    push!(message, 0x80)
    while length(message) % 64 != 56
        push!(message, 0x00)
    end
    for i in 0:7
        push!(message, (bit_length >> (8 * i)) % UInt8)
    end
    return message
end

# Read the little-endian 32-bit word that starts at index `i`.
function md5_word(bytes::Vector{UInt8}, i::Int)::UInt32
    return UInt32(bytes[i]) |
           (UInt32(bytes[i + 1]) << 8) |
           (UInt32(bytes[i + 2]) << 16) |
           (UInt32(bytes[i + 3]) << 24)
end

# Compute the MD5 digest of `data` as lowercase hexadecimal digits.
function md5_hex(data::Vector{UInt8})::String
    message = md5_pad(data)
    a0, b0, c0, d0 = 0x67452301, 0xefcdab89, 0x98badcfe, 0x10325476
    for start in 1:64:length(message)
        words = UInt32[md5_word(message, start + 4 * j) for j in 0:15]
        a, b, c, d = a0, b0, c0, d0
        for i in 0:63
            if i < 16
                f = (b & c) | (~b & d)
                g = i
            elseif i < 32
                f = (d & b) | (~d & c)
                g = (5 * i + 1) % 16
            elseif i < 48
                f = xor(b, c, d)
                g = (3 * i + 5) % 16
            else
                f = xor(c, b | ~d)
                g = (7 * i) % 16
            end
            mixed = a + f + MD5_CONSTANTS[i + 1] + words[g + 1]
            a, d, c, b = d, c, b, b + bitrotate(mixed, MD5_SHIFTS[i + 1])
        end
        a0 += a
        b0 += b
        c0 += c
        d0 += d
    end
    return join(string(bswap(word), base = 16, pad = 8) for word in (a0, b0, c0, d0))
end

"""
    string_to_md5(text::String) -> Union{String,Nothing}

Return the MD5 hash of the UTF-8 bytes of `text`, as a string of 32 lowercase
hexadecimal digits. If `text` is empty, return `nothing`.

# Examples
```julia
julia> string_to_md5("Hello world")
"3e25960a79dbc69b674cd4ec67a72c62"
```
"""
function string_to_md5(text::String)::Union{String,Nothing}
    isempty(text) && return nothing
    return md5_hex(collect(UInt8, codeunits(text)))
end
