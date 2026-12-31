defmodule Solution do
  @doc """
  Finds the strongest extension of a class.

  You are given the name of a class (a string) and a list of extensions.
  The extensions are to be used to load additional classes to the class. The
  strength of an extension is as follows: let `cap` be the number of uppercase
  letters in the extension's name, and let `sm` be the number of lowercase
  letters in the extension's name; the strength is given by the difference
  `cap - sm`.

  Find the strongest extension and return a string in this format:
  `"ClassName.StrongestExtensionName"`.

  If two or more extensions have the same strength, choose the one that comes
  first in the list.

  For example, given `"Slices"` as the class and the list of extensions
  `["SErviNGSliCes", "Cheese", "StuFfed"]`, return `"Slices.SErviNGSliCes"`,
  since `"SErviNGSliCes"` is the strongest extension (its strength is -1).

  ## Examples

      iex> Solution.strongest_extension("my_class", ["AA", "Be", "CC"])
      "my_class.AA"

  """
  @spec strongest_extension(String.t(), [String.t()]) :: String.t()
  def strongest_extension(class_name, extensions) do
    # Enum.max_by/2 returns the first of the maximal elements.
    "#{class_name}.#{Enum.max_by(extensions, &strength/1)}"
  end

  defp strength(extension) do
    count(extension, ~r/\p{Lu}/u) - count(extension, ~r/\p{Ll}/u)
  end

  defp count(string, regex) do
    regex |> Regex.scan(string) |> length()
  end
end
