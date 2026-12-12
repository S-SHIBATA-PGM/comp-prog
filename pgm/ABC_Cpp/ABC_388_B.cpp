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
    int N, D;
    cin >> N >> D;
    constexpr string_view yn = "\n";
    constexpr int one = 1;
    constexpr int zero = 0;
    vector<int> T (N), L (N);
    REP (i, N) {
        cin >> T[i] >> L[i];
    }
    FOR (k, one, D + one) {
        int max_val = zero;
        REP (i, N) {
            int weight = T[i] * (L[i] + k);
            max_val = max (max_val, weight);
        }
        cout << max_val << yn;
    }
    return 0;
}