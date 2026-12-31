defmodule Solution do
  @doc """
  There are eight planets in our solar system: the closest to the Sun
  is Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn,
  Uranus, Neptune.

  Takes two planet names as strings, `planet1` and `planet2`, and returns
  a list of all planets whose orbits are located between the orbit of
  `planet1` and the orbit of `planet2`, sorted by their proximity to the Sun.

  Returns an empty list if `planet1` or `planet2` is not a correct planet name.

  ## Examples

      iex> Solution.bf("Jupiter", "Neptune")
      ["Saturn", "Uranus"]

      iex> Solution.bf("Earth", "Mercury")
      ["Venus"]

      iex> Solution.bf("Mercury", "Uranus")
      ["Venus", "Earth", "Mars", "Jupiter", "Saturn"]

  """
  @spec bf(String.t(), String.t()) :: [String.t()]
  def bf(planet1, planet2) do
    raise "not implemented"
  end
end
