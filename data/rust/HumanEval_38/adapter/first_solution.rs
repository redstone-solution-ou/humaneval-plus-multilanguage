/// Returns the encoded string, obtained by cycling groups of three characters.
pub fn encode_cyclic(s: &str) -> String {
    let chars: Vec<char> = s.chars().collect();
    let mut encoded = String::with_capacity(s.len());
    // Split the string into groups of three characters.
    for group in chars.chunks(3) {
        // Cycle the characters of each group, unless it has fewer than three.
        match group {
            [a, b, c] => encoded.extend([b, c, a]),
            rest => encoded.extend(rest),
        }
    }
    encoded
}

/// Takes as input a string encoded with the [`encode_cyclic`] function.
/// Returns the decoded string.
pub fn decode_cyclic(s: &str) -> String {
    let chars: Vec<char> = s.chars().collect();
    let mut decoded = String::with_capacity(s.len());
    for group in chars.chunks(3) {
        match group {
            [a, b, c] => decoded.extend([c, a, b]),
            rest => decoded.extend(rest),
        }
    }
    decoded
}
