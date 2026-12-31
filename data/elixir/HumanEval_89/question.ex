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
    raise "not implemented"
  end
end
