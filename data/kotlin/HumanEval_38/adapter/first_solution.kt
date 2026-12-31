/**
 * Returns the string encoded by cycling groups of three characters.
 */
fun encodeCyclic(s: String): String =
    // Split the string into groups of three characters, and cycle the characters in each group,
    // unless the group has fewer than three characters.
    s.chunked(3).joinToString("") { group ->
        if (group.length == 3) group.substring(1) + group[0] else group
    }

/**
 * Takes as input a string encoded with the [encodeCyclic] function. Returns the decoded string.
 */
fun decodeCyclic(s: String): String {
    return s.chunked(3).joinToString("") { group ->
        if (group.length == 3) group.substring(2) + group.substring(0, 2) else group
    }
}
