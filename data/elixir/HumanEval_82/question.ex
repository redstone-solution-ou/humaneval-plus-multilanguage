defmodule Solution do
  @doc """
  Takes a string and returns `true` if the length of the string (its number
  of code points) is a prime number, or `false` otherwise.

  ## Examples

      iex> Solution.prime_length?("Hello")
      true

      iex> Solution.prime_length?("abcdcba")
      true

      iex> Solution.prime_length?("kittens")
      true

      iex> Solution.prime_length?("orange")
      false

  """
  @spec prime_length?(String.t()) :: boolean()
  def prime_length?(string) do
    raise "not implemented"
  end
end
