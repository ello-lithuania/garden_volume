:- module(garden_volume,
          [ bed_litres/4,          % +LengthM, +WidthM, +DepthCm, -Litres
            round_bed_litres/3,    % +DiameterM, +DepthCm, -Litres
            pot_litres/4,          % +TopCm, +BottomCm, +HeightCm, -Litres
            bags/3,                % +Litres, +BagLitres, -Bags
            covered_area/3         % +Litres, +DepthCm, -SquareMetres
          ]).
:- use_module(library(error)).

/** <module> Soil, compost and mulch volume

All results are plain geometry. Loose soil settles after watering, so
buying a little more than the calculated volume is usually sensible.
*/

%!  bed_litres(+LengthM, +WidthM, +DepthCm, -Litres) is det.
%
%   Volume of a rectangular bed.

bed_litres(Length, Width, Depth, Litres) :-
    positive([Length, Width, Depth]),
    Litres is float(Length*Width*Depth*10).

%!  round_bed_litres(+DiameterM, +DepthCm, -Litres) is det.
%
%   Volume of a round bed.

round_bed_litres(Diameter, Depth, Litres) :-
    positive([Diameter, Depth]),
    Litres is pi*Diameter*Diameter/4*Depth*10.

%!  pot_litres(+TopCm, +BottomCm, +HeightCm, -Litres) is det.
%
%   Volume of a round pot with sloping walls. TopCm and BottomCm are
%   inner diameters.

pot_litres(Top, Bottom, Height, Litres) :-
    positive([Top, Bottom, Height]),
    A is Top/2.0,
    B is Bottom/2.0,
    Litres is pi*Height/3*(A*A+A*B+B*B)/1000.

%!  bags(+Litres, +BagLitres, -Bags) is det.
%
%   Number of whole bags needed. The quotient is rounded to six decimals
%   first, so that a tiny floating point error never costs an extra bag.

bags(Litres, Bag, Bags) :-
    positive([Litres, Bag]),
    Bags is max(1, ceiling(round(Litres/float(Bag)*1000000)/1000000.0)).

%!  covered_area(+Litres, +DepthCm, -SquareMetres) is det.
%
%   Area that a volume covers at the given depth.

covered_area(Litres, Depth, Area) :-
    positive([Litres, Depth]),
    Area is Litres/(Depth*10.0).

positive(Values) :-
    forall(member(V, Values), positive_number(V)).

positive_number(V) :-
    must_be(number, V),
    (   V > 0
    ->  true
    ;   type_error(positive_number, V)
    ).
