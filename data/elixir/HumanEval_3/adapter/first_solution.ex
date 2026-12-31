defmodule Solution do
  @doc """
  Given a list of deposit and withdrawal operations on a bank account that
  starts with a zero balance, detects whether the balance of the account falls
  below zero at any point.

  Returns `true` if it does, and `false` otherwise.

  ## Examples

      iex> Solution.below_zero?([1, 2, 3])
      false

      iex> Solution.below_zero?([1, 2, -4, 5])
      true

  """
  @spec below_zero?([integer()]) :: boolean()
  def below_zero?(operations) do
    operations
    |> Enum.scan(&+/2)
    |> Enum.any?(&(&1 < 0))
  end
end
