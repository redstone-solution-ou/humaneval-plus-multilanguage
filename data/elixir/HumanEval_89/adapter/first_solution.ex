defmodule Solution do
  @doc """
  Takes a string as an argument and returns a string encrypted with the
  alphabet being rotated.

  The alphabet should be rotated in a manner such that the letters
  shift down by two multiplied to two places.

  ## Examples

      iex> Solution.encrypt("hi")
      "lm"

      iex> Solution.encrypt("asdfghjkl")
      "ewhjklnop"

      iex> Solution.encrypt("gf")
      "kj"

      iex> Solution.encrypt("et")
      "ix"

  """
  @spec encrypt(String.t()) :: String.t()
  def encrypt(s) do
    for <<c::utf8 <- s>>, into: "", do: <<rotate(c)::utf8>>
  end

  defp rotate(c) when c in ?a..?z, do: ?a + rem(c - ?a + 2 * 2, 26)
  defp rotate(c), do: c
end
