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
    int H, W, X, Y;
    cin >> H >> W >> X >> Y;
    constexpr string_view space = " ";
    constexpr string_view yn = "\n";
    constexpr char c_at_sign = '@';
    constexpr char c_period = '.';
    constexpr char c_sharp = '#';
    constexpr char c_u = 'U';
    constexpr char c_d = 'D';
    constexpr char c_l = 'L';
    constexpr char c_r = 'R';
    constexpr int zero = 0;
    constexpr int one = 1;
    vector<string> S (H);
    REP (i, H) {
        cin >> S[i];
    }
    string T;
    cin >> T;
    int x = X - one;
    int y = Y - one;
    int cnt = zero;
    if (S[x][y] == c_at_sign) {
        cnt++;
        S[x][y] = c_period;
    }
    int len = static_cast<int> (T.size());
    REP (i, len) {
        char dir = T[i];
        int nx = x;
        int ny = y;
        if (dir == c_u) {
            --nx;
        } else if (dir == c_d) {
            ++nx;
        } else if (dir == c_l) {
            --ny;
        } else if (dir == c_r) {
            ++ny;
        }
        if (S[nx][ny] != c_sharp) {
            x = nx;
            y = ny;
            if (S[x][y] == c_at_sign) {
                cnt++;
                S[x][y] = c_period;
            }
        }
    }
    cout << (x + one) << space << (y + one) << space << cnt << yn;
    return 0;
}