defmodule Solution do
  @doc """
  Changes the numerical base of the input number `x` to `base`.

  Returns the string representation after the conversion.
  Base numbers are less than 10.

  ## Examples

      iex> Solution.change_base(8, 3)
      "22"

      iex> Solution.change_base(8, 2)
      "1000"

      iex> Solution.change_base(7, 2)
      "111"

  """
  @spec change_base(non_neg_integer(), 2..9) :: String.t()
  def change_base(x, base) do
    Integer.to_string(x, base)
  end
end
