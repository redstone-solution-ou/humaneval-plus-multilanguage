let check (c: int) (number: bigint) (expected: string) : unit =
    let result = decimalToBinary number
    if result <> expected then
        failwithf "case %d: decimalToBinary returned %A, expected %A" c result expected
