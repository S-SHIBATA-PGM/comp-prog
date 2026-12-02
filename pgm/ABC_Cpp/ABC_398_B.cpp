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
    constexpr string_view Yes = "Yes";
    constexpr string_view No = "No";
    constexpr string_view yn = "\n";
    constexpr int one = 1;
    constexpr int two = 2;
    constexpr int three = 3;
    constexpr int seven = 7;
    constexpr int fourteen = 14;
    constexpr int zero = 0;
    array<int, fourteen> cnt {};
    REP (i, seven) {
        int A;
        cin >> A;
        if (zero <= A && A < fourteen) {
            cnt[A]++;
        }
    }
    bool can_make_full_house = false;
    FOR (i, one, fourteen) {
        FOR (j, one, fourteen) {
            if (i == j)
                continue;
            if (cnt[i] >= three && cnt[j] >= two) {
                can_make_full_house = true;
                break;
            }
        }
        if (can_make_full_house)
            break;
    }
    cout << (can_make_full_house ? Yes : No) << yn;
    return 0;
}