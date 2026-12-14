// Протокол обчислення: Traced<A> — ще одна інтерпретація того самого терму.
// Делегує все алгебрі A і друкує кожен крок: зроби раз, зроби два...
#pragma once
#include <iostream>
#include <optional>
#include <string>
#include <vector>
#include "concepts.hpp"

namespace algebra {

namespace detail {
inline std::string show(int v) { return std::to_string(v); }
inline std::string show(const std::string& s) { return s; }
inline std::string show(const std::vector<int>& v) {  // верх — праворуч
    std::string r = "[";
    for (std::size_t i = 0; i < v.size(); ++i) r += (i ? " " : "") + std::to_string(v[i]);
    return r + "]";
}
template <class T>
std::string show(const std::optional<T>& o) { return o ? show(*o) : "error"; }
// доповнення пробілами за кількістю символів UTF-8, а не байтів
inline std::string pad(std::string s, std::size_t w) {
    std::size_t n = 0;
    for (unsigned char c : s) n += (c & 0xC0) != 0x80;
    if (n < w) s.append(w - n, ' ');
    return s;
}
}  // namespace detail

template <class A>
struct Traced {
    using S = typename A::S;
    A a;
    std::ostream& out = std::cout;
    mutable int step = 0;

    S empty() const { return log("NEWSTACK", a.empty()); }
    S push(const S& s, int x) const { return log("PUSH", a.push(s, x)); }
    S concat(const S& l, const S& r) const
        requires ConcatAlgebra<A>
    {
        return log("CONCAT", a.concat(l, r));
    }

private:
    S log(const char* op, S r) const {
        out << "крок " << ++step << ": " << op << '\n';
        r.for_each([&](auto who, const auto& v) {
            out << "    " << detail::pad(decltype(who)::name, 8) << ' ' << detail::show(v) << '\n';
        });
        return r;
    }
};

}  // namespace algebra
