defmodule Solution do
  @values %{
    "zero" => 0,
    "one" => 1,
    "two" => 2,
    "three" => 3,
    "four" => 4,
    "five" => 5,
    "six" => 6,
    "seven" => 7,
    "eight" => 8,
    "nine" => 9
  }

  @doc """
  Sorts a space-delimited string of number words from `"zero"` to `"nine"`.

  Valid words are `"zero"`, `"one"`, `"two"`, `"three"`, `"four"`, `"five"`,
  `"six"`, `"seven"`, `"eight"` and `"nine"`.

  Returns the string with the numbers sorted from smallest to largest.

  ## Examples

      iex> Solution.sort_numbers("three one five")
      "one three five"

  """
  @spec sort_numbers(String.t()) :: String.t()
  def sort_numbers(numbers) do
    numbers
    |> String.split(" ", trim: true)
    |> Enum.sort_by(&Map.fetch!(@values, &1))
    |> Enum.join(" ")
  end
end
