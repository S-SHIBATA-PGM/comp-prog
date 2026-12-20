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
    int H, W, D;
    cin >> H >> W >> D;
    constexpr string_view yn = "\n";
    constexpr char c_period = '.';
    constexpr int one = 1;
    constexpr int zero = 0;
    vector<Point> floor;
    vector<string> S (H);
    REP (i, H) {
        cin >> S[i];
        REP (j, W) {
            if (S[i][j] == c_period) {
                floor.push_back ({i, j});
            }
        }
    }
    int max_val = zero;
    const int size = static_cast<int> (floor.size());
    REP (i, size) {
        FOR (j, i + one, size) {
            const Point& p1 = floor[i];
            const Point& p2 = floor[j];
            int cnt = zero;
            for (const Point& p : floor) {
                int dist1 = abs (p.y - p1.y) + abs (p.x - p1.x);
                int dist2 = abs (p.y - p2.y) + abs (p.x - p2.x);
                if (dist1 <= D || dist2 <= D) {
                    cnt++;
                }
            }
            max_val = max (max_val, cnt);
        }
    }
    cout << max_val << yn;
    return 0;
}