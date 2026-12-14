// Комбінатор добутку алгебр об'єктів.
// Незалежний учасник бачить лише власну відповідь на підтермах,
// залежний — відповіді всіх учасників (мутуморфізм, Fokkinga 1990).
#pragma once
#include <cstddef>
#include <tuple>
#include <type_traits>
#include "concepts.hpp"

namespace algebra {

namespace detail {
template <class T, class... Ts>
constexpr std::size_t index_of() {
    constexpr bool same[] = {std::is_same_v<T, Ts>...};
    for (std::size_t i = 0; i < sizeof...(Ts); ++i)
        if (same[i]) return i;
    return sizeof...(Ts);
}
}  // namespace detail

template <class... As>
struct Product {
    // носій добутку: кортеж носіїв учасників
    struct S {
        std::tuple<typename As::S...> t;

        template <class A>
        const auto& get() const {
            constexpr std::size_t i = detail::index_of<A, As...>();
            static_assert(i < sizeof...(As), "учасника немає в добутку");
            return std::get<i>(t);
        }

        // обхід відповідей усіх учасників: f(учасник{}, відповідь)
        template <class F>
        void for_each(F&& f) const {
            std::apply([&](const auto&... v) { (f(As{}, v), ...); }, t);
        }
    };

    S empty() const { return S{{As{}.empty()...}}; }

    S push(const S& s, int x) const { return S{{push_one<As>(s, x)...}}; }

    S concat(const S& a, const S& b) const
        requires(ConcatAlgebra<As> && ...)
    {
        return S{{concat_one<As>(a, b)...}};
    }

private:
    template <class A>
    static typename A::S push_one(const S& s, int x) {
        if constexpr (requires(const A& a) { a.push(s, x); })
            return A{}.push(s, x);                    // залежний: бачить усіх
        else
            return A{}.push(s.template get<A>(), x);  // незалежний: лише себе
    }

    template <class A>
    static typename A::S concat_one(const S& a, const S& b) {
        if constexpr (requires(const A& al) { al.concat(a, b); })
            return A{}.concat(a, b);
        else
            return A{}.concat(a.template get<A>(), b.template get<A>());
    }
};

}  // namespace algebra
