# unicode-backend-icu4j

[`unicode-protocol`](https://github.com/egao1980/unicode-protocol) backend over **ICU4J** via [`cl-stack-icu4j`](https://github.com/egao1980/cl-stack-icu4j) (**ABCL**).

Caps: `:properties :normalize :nfkc-casefold :casefold :idna :script :emoji :char-name :breaks :uset`

Joining_Type (0.3.0): `(joining-type #x628)` → `:d` (unicode-protocol 0.3.0, capability `:joining-type`).

## Choosing a backend (0.2.0)

Loading registers this backend with unicode-protocol 0.2.0: tier `:cl-stack` (1st) on ABCL; registered on ABCL only. The protocol picks among registered backends by tier, whatever the load order; `(use-icu4j-backend)` sets this one explicitly. Consumers depend on `cl-stack-unicode` rather than on a backend.
