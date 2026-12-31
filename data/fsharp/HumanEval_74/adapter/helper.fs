let check (c: int) (lst1: string list) (lst2: string list) (expected: string list) : unit =
    let result = totalMatch lst1 lst2
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
