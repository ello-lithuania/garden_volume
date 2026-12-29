# garden_volume

How much soil, compost or mulch a raised bed, a round bed or a pot takes, and how many bags that is. A pack for SWI-Prolog 9, without dependencies.

```
?- pack_install(garden_volume).
?- use_module(library(garden_volume)).
?- bed_litres(2.4, 1.2, 30, L), bags(L, 50, N).
L = 863.9999999999999, N = 18.
```

Every exported predicate is documented in the source with PlDoc. Run the
tests with `swipl -p library=prolog -g run_tests -t halt test/test_garden_volume.pl`.

Made by [sodybai.lt](https://sodybai.lt/) with the help of AI (Claude) and covered by unit tests.

License: BSD-2-Clause, see [LICENSE](LICENSE).
