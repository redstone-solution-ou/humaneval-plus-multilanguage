let check (c: int) (s: string) (n: int64) (expected: int64) : unit =
    let result = fruitDistribution s n
    if result <> expected then
        failwithf "case %d: fruitDistribution %A %d returned %d, expected %d" c s n result expected
