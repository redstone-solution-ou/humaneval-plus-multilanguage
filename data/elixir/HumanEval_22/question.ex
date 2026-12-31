defmodule Solution do
  @doc """
  Filters the given list of any Elixir values, keeping only the integers.

  ## Examples

      iex> Solution.filter_integers(["a", 3.14, 5])
      [5]

      iex> Solution.filter_integers([1, 2, 3, "abc", %{}, []])
      [1, 2, 3]

  """
  @spec filter_integers([any()]) :: [integer()]
  def filter_integers(values) do
    raise "not implemented"
  end
end
