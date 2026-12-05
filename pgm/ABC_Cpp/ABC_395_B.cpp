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
    constexpr char c_period = '.';
    constexpr char c_sharp = '#';
    constexpr char c_yn = '\n';
    constexpr int one = 1;
    constexpr int two = 2;
    string out_buf;
    out_buf.reserve (static_cast<size_t> (N) * static_cast<size_t> (N + one));
    FOR (i, one, N + one) {
        FOR (j, one, N + one) {
            int layer = min ({i, N + one - i, j, N + one - j});
            if (layer % two == one) {
                out_buf.push_back (c_sharp);
            } else {
                out_buf.push_back (c_period);
            }
        }
        out_buf.push_back (c_yn);
    }
    cout << out_buf;
    return 0;
}