// Звірення добутку з прямою моделлю стеку на випадкових термах.
#include <cstdlib>
#include <iostream>
#include <random>
#include <vector>
#include "algebra/product.hpp"
#include "algebra/stack.hpp"

using namespace algebra;
using namespace algebra::stack;

struct Term {
    enum K { Empty, Push, Concat } k;
    int x = 0;
    int l = -1, r = -1;
};

template <class A>
typename A::S eval(const A& a, const std::vector<Term>& ts, int i) {
    const Term& t = ts[i];
    switch (t.k) {
        case Term::Empty: return a.empty();
        case Term::Push: return a.push(eval(a, ts, t.l), t.x);
        default: return a.concat(eval(a, ts, t.l), eval(a, ts, t.r));
    }
}

#define CHECK(c) do { if (!(c)) { std::cerr << "FAIL: " #c "\n"; return EXIT_FAILURE; } } while (0)

int main() {
    static_assert(ConcatAlgebra<Product<Top2, Size2, Second>>);
    using P = Product<Top2, Size2, Second, Self, Pop>;
    std::mt19937 rng(2026);
    int checked = 0;
    for (int trial = 0; trial < 20000; ++trial) {
        std::vector<Term> ts{{Term::Empty}};
        int n = 1 + rng() % 12;
        for (int j = 0; j < n; ++j) {
            int pick = rng() % 3, a = rng() % ts.size(), b = rng() % ts.size();
            if (pick == 0) ts.push_back({Term::Empty});
            else if (pick == 1) ts.push_back({Term::Push, int(rng() % 100), a});
            else ts.push_back({Term::Concat, 0, a, b});
        }
        int root = int(ts.size()) - 1;
        auto s = eval(P{}, ts, root);
        std::vector<int> m = eval(Self{}, ts, root);  // пряма модель, верх у кінці
        int sz = int(m.size());
        CHECK(s.get<Size2>() == sz);
        CHECK(s.get<Top2>() == (sz ? std::optional<int>(m[sz - 1]) : std::nullopt));
        CHECK(s.get<Second>() == (sz >= 2 ? std::optional<int>(m[sz - 2]) : std::nullopt));
        if (sz) CHECK(*s.get<Pop>() == std::vector<int>(m.begin(), m.end() - 1));
        else CHECK(!s.get<Pop>());
        ++checked;
    }
    std::cout << "ok: " << checked << " random terms\n";
}
