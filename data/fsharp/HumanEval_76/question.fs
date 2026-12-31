module Solution

/// Returns true if the number x is a simple power of n, and false otherwise.
/// x is a simple power of n if x = n ** k for some integer k >= 0.
/// Both x and n can be zero or negative, and n ** 0 = 1 for every n.
///
/// For example:
///   isSimplePower 1I 4I = true
///   isSimplePower 2I 2I = true
///   isSimplePower 8I 2I = true
///   isSimplePower 3I 2I = false
///   isSimplePower 3I 1I = false
///   isSimplePower 5I 3I = false
let isSimplePower (x: bigint) (n: bigint) : bool =
    failwith "not implemented"
