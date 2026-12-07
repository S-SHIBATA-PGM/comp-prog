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
    constexpr char c_a = 'A';
    constexpr char c_b = 'B';
    constexpr char c_c = 'C';
    constexpr int one = 1;
    constexpr int zero = 0;
    int len = static_cast<int> (S.size());
    int cnt = zero;
    FOR (j, one, len - one) {
        if (S[j] != c_b) {
            continue;
        }
        for (int d = one;; ++d) {
            int i = j - d;
            int k = j + d;
            if (i < zero || k >= len) {
                break;
            }
            if (S[i] == c_a && S[k] == c_c) {
                cnt++;
            }
        }
    }
    cout << cnt << yn;
    return 0;
}