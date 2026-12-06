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
    constexpr string_view yn = "\n";
    constexpr int zero = 0;
    vector<string> S (N);
    size_t len = zero;
    REP (i, N) {
        cin >> S[i];
        len += S[i].size();
    }
    ALL (stable_sort, S, ([] (const string& a, const string& b) {
             return a.size() < b.size();
         }));
    string str;
    str.reserve (len);
    for (const string& s : S) {
        str += s;
    }
    cout << str << yn;
    return 0;
}