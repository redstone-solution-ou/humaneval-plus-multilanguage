let check (c: int) (numbers: bigint list) (expected: int64) : unit =
    let result = countNums numbers
    if result <> expected then
        failwithf "case %d: got %d, expected %d" c result expected
