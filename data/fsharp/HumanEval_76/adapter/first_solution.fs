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
    if abs n <= 1I then
        // The powers of 0, 1 and -1 are only 1 and n itself.
        x = 1I || x = n
    else
        let rec loop (power: bigint) =
            if power = x then true
            elif abs power >= abs x then false
            else loop (power * n)

        loop 1I
