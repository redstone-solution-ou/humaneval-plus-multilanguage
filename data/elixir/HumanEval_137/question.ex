defmodule Solution do
  @doc """
  Takes two values, each an integer, a float, or a string representing a real
  number, and returns the larger one in its original type.

  Returns `nil` if the values are equal.

  Note: if a real number is represented as a string, the decimal separator
  might be `.` or `,`.

  ## Examples

      iex> Solution.compare_one(1, 2.5)
      2.5

      iex> Solution.compare_one(1, "2,3")
      "2,3"

      iex> Solution.compare_one("5,1", "6")
      "6"

      iex> Solution.compare_one("1", 1)
      nil

  """
  @spec compare_one(number() | String.t(), number() | String.t()) :: number() | String.t() | nil
  def compare_one(a, b) do
    raise "not implemented"
  end
end
