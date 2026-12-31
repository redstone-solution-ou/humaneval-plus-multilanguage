import Foundation

/// Returns the MD5 hash of the UTF-8 encoding of `text`, as a string of
/// 32 lowercase hexadecimal digits.
///
/// If `text` is an empty string, returns `nil`.
///
/// ```swift
/// stringToMD5("Hello world") // "3e25960a79dbc69b674cd4ec67a72c62"
/// stringToMD5("") // nil
/// ```
func stringToMD5(_ text: String) -> String? {
    if text.isEmpty {
        return nil
    }
    return md5Digest(Array(text.utf8)).map { byte in
        let hex = String(byte, radix: 16)
        return hex.count == 1 ? "0" + hex : hex
    }.joined()
}

/// Computes the 16-byte MD5 digest of `message` (RFC 1321).
private func md5Digest(_ message: [UInt8]) -> [UInt8] {
    let shifts: [[UInt32]] = [
        [7, 12, 17, 22],
        [5, 9, 14, 20],
        [4, 11, 16, 23],
        [6, 10, 15, 21],
    ]
    let constants: [UInt32] = (1...64).map { i in
        let value: Double = abs(sin(Double(i))) * 4294967296.0
        return UInt32(value)
    }

    // Padding: a 1 bit, zeros, then the bit length as 64 bits, little-endian.
    var data = message
    data.append(0x80)
    while data.count % 64 != 56 {
        data.append(0)
    }
    let bitLength = UInt64(message.count) &* 8
    for i in 0..<8 {
        data.append(UInt8(truncatingIfNeeded: bitLength >> UInt64(8 * i)))
    }

    var state: [UInt32] = [0x67452301, 0xefcdab89, 0x98badcfe, 0x10325476]

    for start in stride(from: 0, to: data.count, by: 64) {
        var words = [UInt32](repeating: 0, count: 16)
        for i in 0..<64 {
            words[i / 4] |= UInt32(data[start + i]) << UInt32(8 * (i % 4))
        }

        var a = state[0]
        var b = state[1]
        var c = state[2]
        var d = state[3]

        for i in 0..<64 {
            let f: UInt32
            let g: Int
            switch i / 16 {
            case 0:
                f = (b & c) | (~b & d)
                g = i
            case 1:
                f = (d & b) | (~d & c)
                g = (5 * i + 1) % 16
            case 2:
                f = b ^ c ^ d
                g = (3 * i + 5) % 16
            default:
                f = c ^ (b | ~d)
                g = (7 * i) % 16
            }
            var sum: UInt32 = a &+ f
            sum = sum &+ constants[i]
            sum = sum &+ words[g]
            let shift: UInt32 = shifts[i / 16][i % 4]
            let rotated: UInt32 = (sum << shift) | (sum >> (32 - shift))
            a = d
            d = c
            c = b
            b = b &+ rotated
        }

        state[0] = state[0] &+ a
        state[1] = state[1] &+ b
        state[2] = state[2] &+ c
        state[3] = state[3] &+ d
    }

    var digest: [UInt8] = []
    for word in state {
        for i in 0..<4 {
            digest.append(UInt8(truncatingIfNeeded: word >> UInt32(8 * i)))
        }
    }
    return digest
}
