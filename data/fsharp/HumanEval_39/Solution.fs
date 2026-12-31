module Solution

open System.Numerics

/// The first 12 primes: as Miller-Rabin bases, they give an exact answer for every int64.
let private bases =
    [ 2L; 3L; 5L; 7L; 11L; 13L; 17L; 19L; 23L; 29L; 31L; 37L ]

/// Deterministic Miller-Rabin primality test.
let private isPrime (n: int64) : bool =
    if n < 2L then
        false
    else
        match bases |> List.tryFind (fun p -> n % p = 0L) with
        | Some p -> n = p
        | None ->
            // n - 1 = d * 2^s with d odd
            let rec split (d: int64) (s: int) =
                if d % 2L = 0L then split (d / 2L) (s + 1) else (d, s)

            let d, s = split (n - 1L) 0
            let modulus = BigInteger(n)
            let minusOne = modulus - BigInteger.One

            let rec reachesMinusOne (x: BigInteger) (remaining: int) =
                if x = minusOne then true
                elif remaining <= 1 then false
                else reachesMinusOne (x * x % modulus) (remaining - 1)

            bases
            |> List.forall (fun a ->
                let x = BigInteger.ModPow(BigInteger(a), BigInteger(d), modulus)
                x = BigInteger.One || reachesMinusOne x s)

/// <summary>
/// Returns the <c>n</c>-th number (counting from 1) that is both a Fibonacci number and prime.
/// </summary>
/// <example>
/// <code>
/// primeFib 1L // 2L
/// primeFib 2L // 3L
/// primeFib 3L // 5L
/// primeFib 4L // 13L
/// primeFib 5L // 89L
/// </code>
/// </example>
let primeFib (n: int64) : int64 =
    let rec search (current: int64) (next: int64) (remaining: int64) =
        let left = if isPrime current then remaining - 1L else remaining

        if left = 0L then
            current
        else
            search next (Checked.(+) current next) left

    if n < 1L then
        invalidArg (nameof n) "n must be positive"

    search 1L 2L n
