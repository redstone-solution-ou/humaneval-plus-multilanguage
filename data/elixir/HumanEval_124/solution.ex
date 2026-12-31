defmodule Solution do
  @doc """
  Validates a given date string. Returns `true` if the date is valid,
  otherwise `false`.

  The date is valid if all of the following rules are satisfied:

    1. The date string is not empty.
    2. The number of days is not less than 1 or higher than 31 for months
       1, 3, 5, 7, 8, 10, 12. The number of days is not less than 1 or higher
       than 30 for months 4, 6, 9, 11. The number of days is not less than 1 or
       higher than 29 for month 2.
    3. The month is not less than 1 or higher than 12.
    4. The date is in the format `mm-dd-yyyy`.

  ## Examples

      iex> Solution.valid_date?("03-11-2000")
      true

      iex> Solution.valid_date?("15-01-2012")
      false

      iex> Solution.valid_date?("04-0-2040")
      false

      iex> Solution.valid_date?("06-04-2020")
      true

      iex> Solution.valid_date?("06/04/2020")
      false

  """
  @spec valid_date?(String.t()) :: boolean()
  def valid_date?(date) do
    case Regex.run(~r/\A([0-9]{2})-([0-9]{2})-[0-9]{4}\z/, date) do
      [_, month, day] ->
        day = String.to_integer(day)
        day >= 1 and day <= max_day(String.to_integer(month))

      nil ->
        false
    end
  end

  # An invalid month has no valid days.
  defp max_day(2), do: 29
  defp max_day(month) when month in [4, 6, 9, 11], do: 30
  defp max_day(month) when month in 1..12, do: 31
  defp max_day(_month), do: 0
end
