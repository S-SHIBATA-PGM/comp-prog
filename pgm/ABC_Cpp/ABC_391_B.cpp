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
    int N, M;
    cin >> N >> M;
    constexpr string_view space = " ";
    constexpr string_view yn = "\n";
    constexpr int one = 1;
    constexpr int zero = 0;
    vector<string> S (N);
    REP (i, N) {
        cin >> S[i];
    }
    vector<string> T (M);
    REP (i, M) {
        cin >> T[i];
    }
    int max_start = N - M;
    FOR (a, zero, max_start + one) {
        FOR (b, zero, max_start + one) {
            bool is_match = true;
            REP (i, M) {
                REP (j, M) {
                    if (S[a + i][b + j] != T[i][j]) {
                        is_match = false;
                        break;
                    }
                }
                if (!is_match)
                    break;
            }
            if (is_match) {
                cout << (a + one) << space << (b + one) << yn;
                return 0;
            }
        }
    }
    return 0;
}