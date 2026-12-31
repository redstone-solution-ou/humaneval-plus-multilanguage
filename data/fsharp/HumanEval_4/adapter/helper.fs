let check (c: int) (numbers: float list) (expected: float) : unit =
    let result = meanAbsoluteDeviation numbers
    let ok = abs (result - expected) <= 1e-06 + 1e-7 * abs expected
    if not ok then
        failwithf "case %d: got %.17g, expected %.17g" c result expected
