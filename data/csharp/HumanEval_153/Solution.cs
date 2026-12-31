public static class Solution
{
    /// <summary>
    /// You are given the name of a class and a list of extensions. The extensions are to be
    /// used to load additional classes to the class. The strength of an extension is defined
    /// as follows: let CAP be the number of uppercase letters in the extension's name, and let
    /// SM be the number of lowercase letters in the extension's name; the strength is the
    /// difference CAP - SM.
    /// <para>
    /// Find the strongest extension and return a string in this format:
    /// <c>ClassName.StrongestExtensionName</c>.
    /// If two or more extensions have the same strength, choose the one that comes first in
    /// the list.
    /// </para>
    /// <para>
    /// For example, given "Slices" as the class and the extensions
    /// ["SErviNGSliCes", "Cheese", "StuFfed"], return "Slices.SErviNGSliCes", since
    /// "SErviNGSliCes" is the strongest extension (its strength is -1).
    /// </para>
    /// </summary>
    /// <example>
    /// <code>
    /// StrongestExtension("my_class", ["AA", "Be", "CC"]) == "my_class.AA"
    /// </code>
    /// </example>
    /// <param name="className">The name of the class.</param>
    /// <param name="extensions">The names of the extensions; the list is not empty.</param>
    /// <returns>The class name and the strongest extension's name, joined by a dot.</returns>
    public static string StrongestExtension(string className, List<string> extensions)
    {
        string strongest = extensions[0];
        int best = Strength(strongest);

        foreach (string extension in extensions)
        {
            int strength = Strength(extension);
            if (strength > best)
            {
                best = strength;
                strongest = extension;
            }
        }

        return $"{className}.{strongest}";
    }

    private static int Strength(string name) =>
        name.Count(char.IsUpper) - name.Count(char.IsLower);
}
