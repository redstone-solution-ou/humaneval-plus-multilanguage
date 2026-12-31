import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HexFormat;
import java.util.Optional;

public class Solution {

    /**
     * Returns the MD5 hash of the given string, as a string of 32 lowercase
     * hexadecimal digits. The hash is computed over the UTF-8 encoding of the string.
     *
     * <p>Example:
     * <pre>{@code
     * stringToMd5("Hello world") // Optional.of("3e25960a79dbc69b674cd4ec67a72c62")
     * }</pre>
     *
     * @param text the string to hash, not null
     * @return the MD5 hash of {@code text}, or {@code Optional.empty()} if {@code text}
     *         is an empty string
     */
    public static Optional<String> stringToMd5(String text) {
        if (text.isEmpty()) {
            return Optional.empty();
        }
        try {
            MessageDigest md5 = MessageDigest.getInstance("MD5");
            byte[] digest = md5.digest(text.getBytes(StandardCharsets.UTF_8));
            return Optional.of(HexFormat.of().formatHex(digest));
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException("MD5 is not available", e);
        }
    }
}
