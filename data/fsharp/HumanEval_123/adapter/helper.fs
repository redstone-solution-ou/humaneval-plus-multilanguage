let formatList (values: bigint list) : string =
    "[" + String.Join("; ", values |> List.map string) + "]"

let check (c: int) (n: bigint) (expected: bigint list) : unit =
    let result = getOddCollatz n
    if result <> expected then
        failwithf "case %d: getOddCollatz %s returned %s, expected %s" c (string n) (formatList result) (formatList expected)
