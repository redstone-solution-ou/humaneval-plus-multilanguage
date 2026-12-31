function strength(name) {
  const upper = name.match(/\p{Lu}/gu)?.length ?? 0;
  const lower = name.match(/\p{Ll}/gu)?.length ?? 0;
  return upper - lower;
}

/**
 * Finds the strongest extension of a class.
 *
 * You are given the name of a class and an array of extension names. The
 * extensions are to be used to load additional classes to the class. The
 * strength of an extension is CAP - SM, where CAP is the number of uppercase
 * letters in the extension's name and SM is the number of lowercase letters
 * in the extension's name.
 *
 * Find the strongest extension and return a string in this format:
 * `ClassName.StrongestExtensionName`. If two or more extensions have the same
 * strength, choose the one that comes first in the array.
 *
 * For example, given "Slices" as the class and the extensions
 * ["SErviNGSliCes", "Cheese", "StuFfed"], return "Slices.SErviNGSliCes",
 * since "SErviNGSliCes" is the strongest extension (its strength is -1).
 *
 * @example
 * strongestExtension("my_class", ["AA", "Be", "CC"]); // "my_class.AA"
 *
 * @param {string} className - The name of the class.
 * @param {string[]} extensions - The names of the extensions (at least one).
 * @returns {string} The class name and its strongest extension, joined by a dot.
 */
export function strongestExtension(className, extensions) {
  let strongest = extensions[0];
  let best = strength(strongest);
  for (const extension of extensions.slice(1)) {
    const current = strength(extension);
    if (current > best) {
      best = current;
      strongest = extension;
    }
  }
  return `${className}.${strongest}`;
}
