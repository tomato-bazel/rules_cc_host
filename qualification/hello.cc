#if !defined(__clang__) || __clang_major__ != 18 || __clang_minor__ != 1 || \
    __clang_patchlevel__ != 8
#error "Expected Clang 18.1.8 from rules_cc_host"
#endif

int main() { return 0; }
