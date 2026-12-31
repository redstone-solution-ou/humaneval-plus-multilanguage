defmodule Solution do
  @doc """
  Given a positive integer `n`, returns a tuple `{even, odd}` with the number of
  even and odd integer palindromes that fall within the range `1..n`, inclusive.

  ## Examples

      iex> Solution.even_odd_palindrome(3)
      {1, 2}

  The integer palindromes are 1, 2, 3. One of them is even, and two of them are odd.

      iex> Solution.even_odd_palindrome(12)
      {4, 6}

  The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of them are even,
  and six of them are odd.

  ## Notes

    * `1 <= n <= 1000`
    * The returned tuple has the number of even and odd integer palindromes,
      respectively.
  """
  @spec even_odd_palindrome(pos_integer()) :: {non_neg_integer(), non_neg_integer()}
  def even_odd_palindrome(n) do
    Enum.reduce(1..n//1, {0, 0}, fn i, {even, odd} ->
      cond do
        not palindrome?(i) -> {even, odd}
        rem(i, 2) == 0 -> {even + 1, odd}
        true -> {even, odd + 1}
      end
    end)
  end

  defp palindrome?(i) do
    digits = Integer.digits(i)
    digits == Enum.reverse(digits)
  end
end
