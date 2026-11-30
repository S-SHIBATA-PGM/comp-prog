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
    ll N, M;
    cin >> N >> M;
    constexpr string_view inf = "inf";
    constexpr string_view yn = "\n";
    constexpr ll limit = 1000000000LL;
    constexpr ll one = 1LL;
    ll sum = one;
    ll term = one;
    for (ll i = one; i <= M; ++i) {
        term *= N;
        sum += term;
        if (sum > limit) {
            cout << inf << yn;
            return 0;
        }
    }
    cout << sum << yn;
    return 0;
}