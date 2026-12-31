let check (c: int) (lst1: int64 list) (lst2: int64 list) (expected: string) : unit =
    let result = exchange lst1 lst2
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
