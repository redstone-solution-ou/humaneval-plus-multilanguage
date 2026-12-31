let check (c: int) (interval1: int64 * int64) (interval2: int64 * int64) (expected: string) : unit =
    let result = intersection interval1 interval2
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
