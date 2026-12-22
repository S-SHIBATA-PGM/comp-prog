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
    string S;
    cin >> S;
    constexpr char c_vertical_bar = '|';
    constexpr char c_hyphen = '-';
    constexpr string_view space = " ";
    constexpr string_view yn = "\n";
    constexpr int zero = 0;
    vector<int> A;
    const int len = static_cast<int> (S.size());
    int cnt = zero;
    REP (i, len) {
        char c = S[i];
        if (c == c_hyphen) {
            ++cnt;
        } else if (c == c_vertical_bar) {
            if (cnt > zero) {
                A.push_back (cnt);
                cnt = zero;
            }
        }
    }
    const int size = static_cast<int> (A.size());
    REP (i, size) {
        if (i > zero) {
            cout << space;
        }
        cout << A[static_cast<size_t> (i)];
    }
    cout << yn;
    return 0;
}