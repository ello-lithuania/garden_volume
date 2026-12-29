:- encoding(utf8).
:- use_module(library(plunit)).
:- use_module(library(aggregate)).
:- use_module(library(garden_volume)).

:- begin_tests(garden_volume).
test(bed, L =:= 864) :- bed_litres(2.4, 1.2, 30, L0), L is round(L0*1e6)/1.0e6.
test(round_bed, L == 235619) :- round_bed_litres(1, 30, L0), L is round(L0*1000).
test(cylinder, true(abs(L-pi) < 1.0e-9)) :- pot_litres(20, 20, 10, L).
test(cone_is_smaller, true(A < B)) :- pot_litres(30, 20, 25, A), pot_litres(30, 30, 25, B).
test(bags, N == 18) :- bags(864, 50, N).
test(bags_exact, N == 10) :- bags(30.000000000000004, 3, N).
test(bags_minimum, N == 1) :- bags(0.5, 50, N).
test(area, A =:= 10) :- covered_area(500, 5, A).
test(zero, error(type_error(positive_number, 0))) :- bed_litres(0, 1, 10, _).
test(text, error(type_error(number, a))) :- bags(a, 1, _).
test(unbound, error(instantiation_error)) :- covered_area(_, 1, _).
:- end_tests(garden_volume).
