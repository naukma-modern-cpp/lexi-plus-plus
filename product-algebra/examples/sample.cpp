// Терм sample з §7: записано один раз, інтерпретується будь-якою алгеброю.
// Протокол друкується на екран і записується у protocol.txt
#include <fstream>
#include <iostream>
#include "algebra/product.hpp"
#include "algebra/stack.hpp"
#include "algebra/trace.hpp"
#ifdef _WIN32
#include <windows.h>
#endif

using namespace algebra;
using namespace algebra::stack;

// той самий терм, що й у §7, записаний покроково: порядок обчислення аргументів
// у C++ не визначено, а протокол має бути однаковим для всіх компіляторів
template <ConcatAlgebra A>
typename A::S sample(const A& a) {
    auto s0 = a.empty();
    auto s1 = a.push(s0, 1);
    auto s2 = a.push(s1, 2);
    return a.concat(s0, s2);
}

int main() {
#ifdef _WIN32
    SetConsoleOutputCP(CP_UTF8);
#endif
    std::cout << "Окремі алгебри:\n"
              << "    Size2    " << sample(Size2{}) << '\n'
              << "    Top2     " << *sample(Top2{}) << "\n\n";

    using P = Product<Show, Top2, Size2, Second, Self, Pop>;
    std::cout << "Добуток Show × Top2 × Size2 × Second × Self × Pop, той самий sample:\n";
    auto r = sample(Traced<P>{});                 // на екран

    std::ofstream file("protocol.txt");           // у файл: та сама інтерпретація,
    sample(Traced<P>{P{}, file});                 // інший потік
    std::cout << "\nрезультат: " << r.get<Show>() << ", Second = " << *r.get<Second>() << '\n'
              << "протокол записано у protocol.txt\n";
}
