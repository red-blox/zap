type Character = Instance.Model
type Shadowed = u8
type Pair = struct { first: Shadowed, second: Shadowed }
type Tree = struct { value: u8, children: Tree[] }

namespace Outer = {
    type Shadowed = string.utf8
    type Local = struct { name: Shadowed, pair: Pair }

    event UsesTopLevel = {
        from: Server,
        type: Reliable,
        call: SingleAsync,
        data: (character: Character, tree: Tree),
    }

    namespace Inner = {
        event UsesParents = {
            from: Client,
            type: Reliable,
            call: SingleAsync,
            data: (shadowed: Shadowed, value: Local, pair: Pair),
        }
    }
}
