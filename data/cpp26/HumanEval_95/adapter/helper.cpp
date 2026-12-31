static void test_check(int c, const std::map<Key, Value>& dict, bool expected) {
    const bool result = check_dict_case(dict);
    if (result != expected) {
        std::cerr << "case " << c << ": got " << (result ? "true" : "false")
                  << ", expected " << (expected ? "true" : "false") << std::endl;
        std::exit(1);
    }
}
