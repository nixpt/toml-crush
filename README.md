# toml.crush

Pure-Crush TOML parser and emitter (**zero host capabilities**). Works anywhere Crush runs (`squeeze`, `crush-pkg`, `crush-run -L`, browser/wasm32).

## API

```crush
import toml { toml_parse, toml_stringify, toml_get }

let res = toml_parse("[capsule]\nname = \"demo\"\n")
if res.ok {
    io.print(toml_get(res.value, "capsule.name").value)  // demo
    io.print(toml_stringify(res.value))
}
```

- `toml_parse(text)` → `{ ok, value, error }` (supports comments, basic/literal strings, ints/floats/bools, multiline arrays, inline tables, dotted keys, `[table]`, and `[[array_of_tables]]`).
- `toml_stringify(doc)` → canonical TOML text (round-trip safe).
- `toml_get(doc, "a.b.c")` → `{ ok, value, error }` safe nested lookup.

## Tests

```sh
./run-tests.sh
```

## License

Licensed under either of [MIT](LICENSE-MIT) or [Apache License 2.0](LICENSE-APACHE) at
your option.
