// Учасники для стеку: незалежні (Top, Size), залежний (Second),
// POP як параморфізм — добуток із тотожною алгеброю Self.
#pragma once
#include <optional>
#include <string>
#include <vector>

namespace algebra::stack {

struct Top {
    static constexpr const char* name = "Top";
    using S = std::optional<int>;
    S empty() const { return std::nullopt; }
    S push(S, int x) const { return x; }
};
struct Size {
    static constexpr const char* name = "Size";
    using S = int;
    S empty() const { return 0; }
    S push(S s, int) const { return s + 1; }
};
struct Top2 : Top { S concat(S a, S b) const { return a ? a : b; } };
struct Size2 : Size { S concat(S a, S b) const { return a + b; } };

// залежний учасник: окремий клас, спільний носій не правимо
struct Second {
    static constexpr const char* name = "Second";
    using S = std::optional<int>;
    S empty() const { return std::nullopt; }
    S push(const auto& s, int) const { return s.template get<Top2>(); }  // старий верх
    S concat(const auto& a, const auto& b) const {
        int n = a.template get<Size2>();
        if (n >= 2) return a.template get<Second>();
        if (n == 1) return b.template get<Top2>();
        return b.template get<Second>();
    }
};

// тотожна алгебра: відновлює сам стек (верх — у кінці вектора)
struct Self {
    static constexpr const char* name = "Self";
    using S = std::vector<int>;
    S empty() const { return {}; }
    S push(S s, int x) const { s.push_back(x); return s; }
    S concat(S a, S b) const { b.insert(b.end(), a.begin(), a.end()); return b; }
};

// POP(NEWSTACK) = error  ->  nullopt
struct Pop {
    static constexpr const char* name = "Pop";
    using S = std::optional<std::vector<int>>;
    S empty() const { return std::nullopt; }
    S push(const auto& s, int) const { return s.template get<Self>(); }  // аксіома (13)
    S concat(const auto& a, const auto& b) const {
        if (a.template get<Size2>() == 0) return b.template get<Pop>();
        return Self{}.concat(*a.template get<Pop>(), b.template get<Self>());
    }
};

// терм як рядок: показує, що саме обчислюється на кожному кроці
struct Show {
    static constexpr const char* name = "терм";
    using S = std::string;
    S empty() const { return "NEWSTACK"; }
    S push(S s, int x) const { return "PUSH(" + s + ", " + std::to_string(x) + ")"; }
    S concat(S a, S b) const { return "CONCAT(" + a + ", " + b + ")"; }
};

}  // namespace algebra::stack
