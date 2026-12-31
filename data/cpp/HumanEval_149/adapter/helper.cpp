#include <iomanip>

static std::string test_show(const std::vector<std::string>& items) {
    std::ostringstream out;
    out << "{";
    for (std::size_t i = 0; i < items.size(); ++i) {
        if (i > 0) {
            out << ", ";
        }
        out << std::quoted(items[i]);
    }
    out << "}";
    return out.str();
}

static void test_check(int c, const std::vector<std::string>& lst,
                       const std::vector<std::string>& expected) {
    const std::vector<std::string> result = sorted_list_sum(lst);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << test_show(result)
                  << ", expected " << test_show(expected) << std::endl;
        std::exit(1);
    }
}
