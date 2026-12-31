defmodule Solution do
  @doc """
  Given the lengths of the three sides of a triangle, returns the area of the
  triangle rounded to 2 decimal places if the three sides form a valid triangle.
  Otherwise returns `-1`.

  Three sides make a valid triangle when the sum of any two sides is greater
  than the third side.

  ## Examples

      iex> Solution.triangle_area(3, 4, 5)
      6.0

      iex> Solution.triangle_area(1, 2, 10)
      -1

  """
  @spec triangle_area(number(), number(), number()) :: float() | -1
  def triangle_area(a, b, c) do
    if valid_triangle?(a, b, c) do
      # Heron's formula
      s = (a + b + c) / 2
      Float.round(:math.sqrt(s * (s - a) * (s - b) * (s - c)), 2)
    else
      -1
    end
  end

  defp valid_triangle?(a, b, c) do
    a + b > c and a + c > b and b + c > a
  end
end
