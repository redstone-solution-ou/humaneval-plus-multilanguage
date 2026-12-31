module Solution

let private planets =
    [ "Mercury"; "Venus"; "Earth"; "Mars"; "Jupiter"; "Saturn"; "Uranus"; "Neptune" ]

let private orbitOf (planet: string) : int option =
    List.tryFindIndex (fun p -> p = planet) planets

/// There are eight planets in our solar system: the closest to the Sun
/// is Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn,
/// Uranus, Neptune.
/// Write a function that takes two planet names as strings, planet1 and planet2.
/// The function should return a list containing all planets whose orbits are
/// located between the orbit of planet1 and the orbit of planet2, sorted by
/// the proximity to the Sun.
/// The function should return an empty list if planet1 or planet2
/// is not a correct planet name.
///
/// Examples:
///   bf "Jupiter" "Neptune" = ["Saturn"; "Uranus"]
///   bf "Earth" "Mercury" = ["Venus"]
///   bf "Mercury" "Uranus" = ["Venus"; "Earth"; "Mars"; "Jupiter"; "Saturn"]
let bf (planet1: string) (planet2: string) : string list =
    match orbitOf planet1, orbitOf planet2 with
    | Some orbit1, Some orbit2 ->
        let inner = min orbit1 orbit2
        let outer = max orbit1 orbit2

        planets
        |> List.indexed
        |> List.filter (fun (orbit, _) -> inner < orbit && orbit < outer)
        |> List.map snd
    | _ -> []
