let check (c: int) (number: float) (expected: float) : unit =
    let result = truncateNumber number
    let ok = abs (result - expected) <= 1e-06 + 1e-7 * abs expected
    if not ok then
        failwithf "case %d: truncateNumber %.17g returned %.17g, expected %.17g" c number result expected
