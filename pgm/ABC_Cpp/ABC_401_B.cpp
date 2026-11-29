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
    constexpr string_view s_login = "login";
    constexpr string_view s_logout = "logout";
    constexpr string_view s_private = "private";
    constexpr string_view yn = "\n";
    constexpr int zero = 0;
    bool is_login = false;
    int cnt = zero;
    REP (i, N) {
        string S;
        cin >> S;
        if (S == s_login) {
            is_login = true;
        } else if (S == s_logout) {
            is_login = false;
        } else if (S == s_private) {
            if (!is_login) {
                cnt++;
            }
        }
    }
    cout << cnt << yn;
    return 0;
}