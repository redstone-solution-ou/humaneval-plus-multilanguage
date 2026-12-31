let planets =
  [ "Mercury"; "Venus"; "Earth"; "Mars";
    "Jupiter"; "Saturn"; "Uranus"; "Neptune" ]

(* Position of a planet, counted from the Sun, if the name is correct. *)
let position name = List.find_index (String.equal name) planets

(** There are eight planets in our solar system: the closest to the Sun is
    Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn,
    Uranus, Neptune.

    [bf planet1 planet2] takes two planet names and returns the list of all
    planets whose orbits are located between the orbit of [planet1] and the
    orbit of [planet2] (both excluded), sorted by proximity to the Sun.

    It returns the empty list if [planet1] or [planet2] is not a correct
    planet name.

    Examples:
    - [bf "Jupiter" "Neptune"] returns [["Saturn"; "Uranus"]]
    - [bf "Earth" "Mercury"] returns [["Venus"]]
    - [bf "Mercury" "Uranus"] returns
      [["Venus"; "Earth"; "Mars"; "Jupiter"; "Saturn"]] *)
let bf (planet1 : string) (planet2 : string) : string list =
  match position planet1, position planet2 with
  | Some i, Some j ->
    let lo = min i j and hi = max i j in
    List.filteri (fun k _ -> lo < k && k < hi) planets
  | _ -> []
