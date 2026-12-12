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
    ll X;
    cin >> X;
    constexpr string_view yn = "\n";
    constexpr ll one = 1LL;
    constexpr ll two = 2LL;
    ll x = X;
    ll n = two;
    while (x > one) {
        x /= n;
        if (x == one) {
            break;
        }
        ++n;
    }
    cout << n << yn;
    return 0;
}