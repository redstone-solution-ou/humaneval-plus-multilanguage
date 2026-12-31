module Solution

/// Returns true if n is a prime number.
let private isPrime (n: int) : bool =
    n >= 2
    && Seq.initInfinite (fun i -> i + 2)
       |> Seq.takeWhile (fun d -> d * d <= n)
       |> Seq.forall (fun d -> n % d <> 0)

/// <summary>
/// Returns true if the length of the string is a prime number, and false otherwise.
/// </summary>
/// <example>
/// <code>
/// primeLength "Hello"   // true
/// primeLength "abcdcba" // true
/// primeLength "kittens" // true
/// primeLength "orange"  // false
/// </code>
/// </example>
let primeLength (text: string) : bool =
    isPrime text.Length
