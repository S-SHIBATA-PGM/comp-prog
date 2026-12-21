#include <bits/stdc++.h>

#define __STDC_FORMAT_MACROS
#define p64 PRId64

#define FOR(i, a, b) for (int i = (a); i < (b); ++i)
#define REP(i, n) FOR (i, 0, n)
#define ALL(f, x, ...)                                                         \
    ([&] (decltype ((x)) ALL) {                                                \
        return f (begin (ALL), end (ALL), ##__VA_ARGS__);                      \
    }) (x)

using namespace std;
using ll = int64_t;
using i128 = __int128_t;

int main() {
    ios::sync_with_stdio (false);
    cin.tie (nullptr);
    string S;
    cin >> S;
    constexpr string_view Yes = "Yes";
    constexpr string_view No = "No";
    constexpr string_view yn = "\n";
    constexpr char c_a = 'a';
    constexpr char c_z = 'z';
    constexpr int one = 1;
    constexpr int two = 2;
    constexpr int zero = 0;
    constexpr int alphabet_size = c_z - c_a + one;
    const int s_len = static_cast<int> (S.size());
    if (s_len % two != zero) {
        cout << No << yn;
        return 0;
    }
    for (int i = zero; i < s_len; i += two) {
        if (S[i] != S[i + one]) {
            cout << No << yn;
            return 0;
        }
    }
    array<int, alphabet_size> cnt {};
    REP (i, s_len) {
        int idx = S[i] - c_a;
        if (idx < zero || idx >= alphabet_size) {
            cout << No << yn;
            return 0;
        }
        ++cnt[static_cast<size_t> (idx)];
    }
    REP (i, alphabet_size) {
        if (cnt[static_cast<size_t> (i)] != zero &&
            cnt[static_cast<size_t> (i)] != two) {
            cout << No << yn;
            return 0;
        }
    }
    cout << Yes << yn;
    return 0;
}