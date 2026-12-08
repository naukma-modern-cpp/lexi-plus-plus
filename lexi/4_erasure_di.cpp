// ===== Lexi, механізм 4: стирання типів, std::function, корінь композиції =====
// Гліфи без спільної бази; новий вбудований об'єкт (таблиця) — лише рядок реєстру
// фабрик у корені композиції. Історія undo — колекція дій (Команда) у std::function.
// Збирання: C++20.
#include "document_text.h"
#include <functional>
#include <map>
#include <memory>

// Операція 2 (text, для перевірки орфографії) додана пізніше, ніж draw.
// Стирання типів фіксує набір операцій, тож для неї довелося змінити:
// концепт GlyphLike, Concept, Model, AnyGlyph і КОЖЕН гліф (позначено «оп. 2»).
// Це ціна нової операції в цьому механізмі: вісь 2 проблеми виразності.
template <typename T>
concept GlyphLike = requires(const T& g) { g.draw(); { g.text() } -> std::convertible_to<std::string>; };

class AnyGlyph {
    struct Concept {
        virtual ~Concept() = default;
        virtual void draw() const = 0;
        virtual std::string text() const = 0;           // оп. 2
    };
    template <GlyphLike T>
    struct Model final : Concept {
        T g;
        explicit Model(T v) : g(std::move(v)) {}
        void draw() const override { g.draw(); }
        std::string text() const override { return g.text(); }   // оп. 2
    };
    std::shared_ptr<const Concept> self;
public:
    template <GlyphLike T>
    AnyGlyph(T g) : self(std::make_shared<Model<T>>(std::move(g))) {}
    void draw() const { self->draw(); }
    std::string text() const { return self->text(); }          // оп. 2
};

struct Char  { char c;  void draw() const { std::cout << c; }     std::string text() const { return std::string(1, c); } };   // text — оп. 2
struct Image {          void draw() const { std::cout << "[#]"; } std::string text() const { return " "; } };   // text — оп. 2
struct Table {          void draw() const { std::cout << "[T]"; } std::string text() const { return " "; } };   // плагін; text — оп. 2
struct Row {
    std::vector<AnyGlyph> children;                  // тип колекції не залежить ні від складу, ні від переліку гліфів
    void draw() const { std::cout << '('; for (const auto& g : children) g.draw(); std::cout << ')'; }
    std::string text() const { std::string s; for (const auto& g : children) s += g.text(); return s + ' '; }   // оп. 2
};

// Реєстр фабрик вбудованих об'єктів: ядро DI-контейнера
using Registry = std::map<std::string, std::function<AnyGlyph()>>;

AnyGlyph build(const Node& n, const Registry& reg) {
    switch (n.kind) {
    case Node::Kind::Char:  return Char{ n.ch };
    case Node::Kind::Embed: return reg.at(n.name)();
    case Node::Kind::Row: {
        Row row;
        for (const auto& k : n.kids) row.children.push_back(build(k, reg));
        return row;
    }
    }
    return Row{};
}

int main() {
    // Корінь композиції: які вбудовані об'єкти підтримує редактор
    Registry reg{
        { "Image", [] { return AnyGlyph{ Image{} }; } },
        { "Table", [] { return AnyGlyph{ Table{} }; } } };   // новий тип: лише рядок реєстру

    AnyGlyph doc = build(load_document(sample + " [Table]"), reg);
    doc.draw(); std::cout << '\n';
    spell_report(doc.text());

    // Команда: історія undo як колекція дій
    std::string buffer = "abc";
    std::vector<std::function<void()>> undo;
    for (char c : std::string("xyz")) {
        buffer += c;
        undo.push_back([&buffer] { buffer.pop_back(); });
    }
    std::cout << buffer << " -> ";
    while (!undo.empty()) { undo.back()(); undo.pop_back(); }
    std::cout << buffer << '\n';
}
