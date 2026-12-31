<?php

declare(strict_types=1);

/**
 * Returns the number of uppercase letters minus the number of lowercase letters.
 */
function extension_strength(string $extension): int
{
    return (int) preg_match_all('/\p{Lu}/u', $extension)
        - (int) preg_match_all('/\p{Ll}/u', $extension);
}

/**
 * You are given the name of a class (a string) and a list of extensions.
 * The extensions are to be used to load additional classes to the class.
 * The strength of an extension is defined as follows: let CAP be the number
 * of uppercase letters in the extension's name, and let SM be the number of
 * lowercase letters in the extension's name; the strength is CAP - SM.
 *
 * Find the strongest extension and return a string in this format:
 * ClassName.StrongestExtensionName.
 *
 * If two or more extensions have the same strength, choose the one that
 * comes first in the list.
 *
 * For example, if you are given "Slices" as the class and the extensions
 * ['SErviNGSliCes', 'Cheese', 'StuFfed'], return 'Slices.SErviNGSliCes',
 * since 'SErviNGSliCes' is the strongest extension (its strength is -1).
 *
 * Example:
 *
 *     strongest_extension('my_class', ['AA', 'Be', 'CC']) === 'my_class.AA'
 *
 * @param string       $className  the name of the class
 * @param list<string> $extensions the names of the extensions (at least one)
 *
 * @return string the class name and the strongest extension, joined by a dot
 */
function strongest_extension(string $className, array $extensions): string
{
    $strongest = '';
    $maxStrength = null;

    foreach ($extensions as $extension) {
        $strength = extension_strength($extension);
        if ($maxStrength === null || $strength > $maxStrength) {
            $maxStrength = $strength;
            $strongest = $extension;
        }
    }

    return $className . '.' . $strongest;
}
