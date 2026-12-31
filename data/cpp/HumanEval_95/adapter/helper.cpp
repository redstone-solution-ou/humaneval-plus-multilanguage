using test_value = std::variant<std::int64_t, double, std::string>;
using test_map = std::map<std::string, test_value>;

static void test_check(int c, const test_map& dict, bool expected) {
    const bool result = check_dict_case(dict);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << std::boolalpha << result
                  << ", expected " << expected << std::endl;
        std::exit(1);
    }
}
