# kilohinta (GNU Octave)

Price-per-kilo (kilohinta) calculations for GNU Octave. Compare grocery
and coffee offers by EUR/kg instead of pack price, so a 450 g bag and a
500 g bag can be ranked fairly: `eur_per_kg = price * 1000 / grams`.

Version 1.0.0, MIT licensed (see `LICENSE` / `COPYING`).

## Install and use

```octave
pkg install kilohinta-1.0.0.tar.gz
pkg load kilohinta

kilohinta (5.49, 450)                          % 12.20 EUR/kg
kilohinta (6.00, 500)                          % 12.00 EUR/kg
[eurkg, order] = kilohinta_compare ([5.49, 6.00], [450, 500])
```

`kilohinta` is vectorised and validates its inputs (finite, price >= 0,
grams > 0). `kilohinta_compare` ranks offers cheapest per kilo first.

## Tests

```octave
test kilohinta
test kilohinta_compare
```

or `octave --no-gui tests/test_kilohinta.m` from the package root.

For live Finnish coffee offers compared by kilohinta, see the [Kahvi Tarjous kilohintalaskuri](https://kahvitarjous.com/kahvin-kilohinta/).
