(ns solution)

(def ^:private planets
  ["Mercury" "Venus" "Earth" "Mars" "Jupiter" "Saturn" "Uranus" "Neptune"])

(def ^:private planet-index
  (zipmap planets (range)))

(defn bf
  "There are eight planets in our solar system: the closest to the Sun is
  Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn,
  Uranus, Neptune.

  Takes two planet names as strings, planet1 and planet2, and returns a
  vector of all planets whose orbits are located between the orbit of
  planet1 and the orbit of planet2, sorted by proximity to the Sun.

  Returns an empty vector if planet1 or planet2 is not a correct planet name.

  Examples:
    (bf \"Jupiter\" \"Neptune\") ;=> [\"Saturn\" \"Uranus\"]
    (bf \"Earth\" \"Mercury\")   ;=> [\"Venus\"]
    (bf \"Mercury\" \"Uranus\")  ;=> [\"Venus\" \"Earth\" \"Mars\" \"Jupiter\" \"Saturn\"]"
  [planet1 planet2]
  (let [i (planet-index planet1)
        j (planet-index planet2)]
    (if (and i j)
      (mapv planets (range (inc (min i j)) (max i j)))
      [])))
