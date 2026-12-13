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
    int X;
    cin >> X;
    constexpr string_view yn = "\n";
    constexpr int one = 1;
    constexpr int nine = 9;
    constexpr int zero = 0;
    int sum = zero;
    FOR (i, one, nine + one) {
        FOR (j, one, nine + one) {
            int product = i * j;
            if (product != X) {
                sum += product;
            }
        }
    }
    cout << sum << yn;
    return 0;
}