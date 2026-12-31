#' Planets between two orbits
#'
#' There are eight planets in our solar system: the closest to the Sun is
#' Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn, Uranus,
#' Neptune.
#'
#' Write a function that takes two planet names as strings, `planet1` and
#' `planet2`. The function should return a character vector containing all
#' planets whose orbits are located between the orbit of `planet1` and the
#' orbit of `planet2`, sorted by the proximity to the sun.
#'
#' The function should return an empty character vector, `character(0)`, if
#' `planet1` or `planet2` is not a correct planet name.
#'
#' @param planet1 A single string, the name of the first planet.
#' @param planet2 A single string, the name of the second planet.
#' @return A character vector of planet names, without the two given planets.
#'
#' @examples
#' bf("Jupiter", "Neptune")  # c("Saturn", "Uranus")
#' bf("Earth", "Mercury")    # "Venus"
#' bf("Mercury", "Uranus")   # c("Venus", "Earth", "Mars", "Jupiter", "Saturn")
bf <- function(planet1, planet2) {
  planets <- c("Mercury", "Venus", "Earth", "Mars",
               "Jupiter", "Saturn", "Uranus", "Neptune")
  i <- match(planet1, planets)
  j <- match(planet2, planets)
  if (is.na(i) || is.na(j)) {
    return(character(0))
  }
  positions <- seq_along(planets)
  planets[positions > min(i, j) & positions < max(i, j)]
}
