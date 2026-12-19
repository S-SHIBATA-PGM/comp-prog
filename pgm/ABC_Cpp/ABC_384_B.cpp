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
class Division {
  public:
    void add_range (int min_rating, int max_rating) {
        bounds_[min_rating] = max_rating;
    }
    bool contains (int rating) const {
        auto it = bounds_.upper_bound (rating);
        if (it == bounds_.begin()) {
            return false;
        }
        --it;
        int max_rating = it->second;
        return rating <= max_rating;
    }

  private:
    map<int, int> bounds_;
};
} // namespace

int main() {
    ios::sync_with_stdio (false);
    cin.tie (nullptr);
    int N, R;
    cin >> N >> R;
    constexpr string_view yn = "\n";
    constexpr int one = 1;
    constexpr int zero = 0;
    constexpr int div1_min = 1600;
    constexpr int div1_max = 2799;
    constexpr int div2_min = 1200;
    constexpr int div2_max = 2399;
    Division div1;
    div1.add_range (div1_min, div1_max);
    Division div2;
    div2.add_range (div2_min, div2_max);
    int rating = R;
    REP (i, N) {
        int D, A;
        cin >> D >> A;
        const Division& curr = (D == one) ? div1 : div2;
        if (curr.contains (static_cast<int> (rating))) {
            rating += A;
        }
    }
    cout << rating << yn;
    return 0;
}