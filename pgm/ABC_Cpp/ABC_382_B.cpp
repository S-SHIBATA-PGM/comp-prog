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

namespace {
struct Point {
    int y;
    int x;
};
} // namespace

int main() {
    ios::sync_with_stdio (false);
    cin.tie (nullptr);
    int N, D;
    cin >> N >> D;
    string S;
    cin >> S;
    constexpr string_view yn = "\n";
    constexpr char c_at_sign = '@';
    constexpr char c_period = '.';
    constexpr int one = 1;
    constexpr int zero = 0;
    int eaten = zero;
    for (int i = N - one; i >= zero; --i) {
        if (S[i] == c_at_sign) {
            S[i] = c_period;
            ++eaten;
            if (eaten == D) {
                break;
            }
        }
    }
    cout << S << yn;
    return 0;
}