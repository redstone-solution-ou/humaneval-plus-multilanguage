let check (c: int) (planet1: string) (planet2: string) (expected: string list) : unit =
    let result = bf planet1 planet2
    if result <> expected then
        failwithf "case %d: bf %A %A returned %A, expected %A" c planet1 planet2 result expected
