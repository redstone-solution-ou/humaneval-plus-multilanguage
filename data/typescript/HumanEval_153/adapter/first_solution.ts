function strength(extension: string): number {
  let result = 0;
  for (const char of extension) {
    if (/\p{Uppercase}/u.test(char)) {
      result++;
    } else if (/\p{Lowercase}/u.test(char)) {
      result--;
    }
  }
  return result;
}

/**
 * Finds the strongest extension of a class.
 *
 * You are given the name of a class and a list of extensions. The extensions
 * are used to load additional classes to the class. The strength of an
 * extension is `CAP - SM`, where `CAP` is the number of uppercase letters in
 * the extension's name and `SM` is the number of lowercase letters in the
 * extension's name.
 *
 * Find the strongest extension and return a string in this format:
 * `ClassName.StrongestExtensionName`. If two or more extensions have the same
 * strength, choose the one that comes first in the list.
 *
 * For example, given `"Slices"` as the class and the extensions
 * `["SErviNGSliCes", "Cheese", "StuFfed"]`, return `"Slices.SErviNGSliCes"`,
 * since `"SErviNGSliCes"` is the strongest extension (its strength is -1).
 *
 * @example
 * strongestExtension("my_class", ["AA", "Be", "CC"]); // "my_class.AA"
 *
 * @param className - The name of the class.
 * @param extensions - The names of the extensions, a non-empty list.
 * @returns The class name and the strongest extension's name, joined by a dot.
 */
export function strongestExtension(className: string, extensions: string[]): string {
  let strongest = "";
  let maxStrength = -Infinity;
  for (const extension of extensions) {
    const current = strength(extension);
    if (current > maxStrength) {
      maxStrength = current;
      strongest = extension;
    }
  }
  return `${className}.${strongest}`;
}
