let check (c: int) (value: string) (expected: bigint) : unit =
    let result = closestInteger value
    if result <> expected then
        failwithf "case %d: closestInteger %A returned %s, expected %s" c value (result.ToString()) (expected.ToString())
