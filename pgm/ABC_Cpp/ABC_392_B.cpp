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
    constexpr string_view blank = "";
    constexpr string_view space = " ";
    constexpr string_view yn = "\n";
    constexpr int one = 1;
    constexpr int zero = 0;
    vector<bool> A (N + one, false);
    REP (i, M) {
        int a;
        cin >> a;
        if (one <= a && a <= N) {
            A[a] = true;
        }
    }
    string X;
    string_view sep = blank;
    int C = zero;
    FOR (i, one, N + one) {
        if (!A[i]) {
            X += sep;
            X += to_string (i);
            C++;
            sep = space;
        }
    }
    cout << C << yn;
    cout << X << yn;
    return 0;
}