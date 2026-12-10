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
    int N;
    cin >> N;
    constexpr string_view Yes = "Yes";
    constexpr string_view No = "No";
    constexpr string_view yn = "\n";
    constexpr int one = 1;
    constexpr int two = 2;
    constexpr int zero = 0;
    vector<ll> A (N);
    REP (i, N) {
        cin >> A[i];
    }
    bool is_geometric = true;
    int limit = max (zero, N - two);
    REP (i, limit) {
        i128 lhs = static_cast<i128> (A[i + one]) * A[i + one];
        i128 rhs = static_cast<i128> (A[i]) * A[i + two];
        if (lhs != rhs) {
            is_geometric = false;
            break;
        }
    }
    cout << (is_geometric ? Yes : No) << yn;
    return 0;
}