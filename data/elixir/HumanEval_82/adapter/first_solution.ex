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
    string
    |> String.codepoints()
    |> length()
    |> prime?()
  end

  defp prime?(n) when n < 2, do: false
  defp prime?(n), do: no_divisor?(n, 2)

  defp no_divisor?(n, d) when d * d > n, do: true
  defp no_divisor?(n, d) when rem(n, d) == 0, do: false
  defp no_divisor?(n, d), do: no_divisor?(n, d + 1)
end
