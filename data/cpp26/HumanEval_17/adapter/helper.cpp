#include <cstdio>

static std::string test_show(const std::vector<std::int64_t>& values) {
    std::string text = "{";
    for (std::size_t i = 0; i < values.size(); ++i) {
        if (i > 0) text += ", ";
        text += std::to_string(values[i]);
    }
    return text + "}";
}

static void test_check(int c, const std::string& music_string,
                       const std::vector<std::int64_t>& expected) {
    const std::vector<std::int64_t> result = parse_music(music_string);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
