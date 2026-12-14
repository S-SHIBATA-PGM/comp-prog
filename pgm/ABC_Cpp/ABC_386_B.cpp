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
    constexpr char c_zero = '0';
    constexpr int one = 1;
    constexpr int two = 2;
    constexpr int zero = 0;
    const int len = static_cast<int> (S.size());
    int cnt = zero;
    int i = zero;
    while (i < len) {
        if (i + one < len && S[i] == c_zero && S[i + one] == c_zero) {
            i += two;
        } else {
            i += one;
        }
        cnt++;
    }
    cout << cnt << yn;
    return 0;
}