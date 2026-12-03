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
    constexpr string_view yn = "\n";
    constexpr char c_i = 'i';
    constexpr char c_o = 'o';
    constexpr int zero = 0;
    char expect = c_i;
    int cnt = zero;
    int n = static_cast<int> (S.size());
    REP (i, n) {
        char c = S[i];
        if (c == expect) {
            expect = (expect == c_i) ? c_o : c_i;
        } else {
            cnt++;
        }
    }
    if (expect == c_o) {
        cnt++;
    }
    cout << cnt << yn;
    return 0;
}