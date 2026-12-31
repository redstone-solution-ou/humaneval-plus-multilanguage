let check (c: int) (arr: int64[]) (expected: int64) : unit =
    let result = smallestChange arr

    if result <> expected then
        failwithf "case %d: got %d, expected %d" c result expected
