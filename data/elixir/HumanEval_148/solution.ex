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
    planets = ["Mercury", "Venus", "Earth", "Mars", "Jupiter", "Saturn", "Uranus", "Neptune"]
    index1 = Enum.find_index(planets, &(&1 == planet1))
    index2 = Enum.find_index(planets, &(&1 == planet2))

    if is_nil(index1) or is_nil(index2) do
      []
    else
      first = min(index1, index2)
      last = max(index1, index2)
      Enum.slice(planets, first + 1, max(last - first - 1, 0))
    end
  end
end
