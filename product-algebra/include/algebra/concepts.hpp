// Сигнатура стеку як концепти C++20 («Шляхи абстракції даних», §7).
#pragma once
#include <concepts>

namespace algebra {

template <class A>
concept StackAlgebra = requires(const A& a, typename A::S s, int x) {
    { a.empty() } -> std::same_as<typename A::S>;
    { a.push(s, x) } -> std::same_as<typename A::S>;
};

template <class A>
concept ConcatAlgebra = StackAlgebra<A> && requires(const A& a, typename A::S s) {
    { a.concat(s, s) } -> std::same_as<typename A::S>;
};

}  // namespace algebra
