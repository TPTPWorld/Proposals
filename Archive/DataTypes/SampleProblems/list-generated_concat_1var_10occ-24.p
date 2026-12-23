%------------------------------------------------------------------------------
% File     : DAT001_1 : TPTP v10.0.0. Released v10.0.0.
% Domain   : Data Structures
% Problem  :
% Version  : Especial.
% English  :

% Refs     :
% Source   : [TPTP]
% Names    :

% Status   : Theorem
% Rating   : ? v10.0.0
% Syntax   : Number of formulae    :   14 (   5 unt;   8 typ;   0 def)
%            Number of atoms       :    8 (   4 equ)
%            Maximal formula atoms :    3 (   1 avg)
%            Number of connectives :    3 (   1   ~;   0   |;   1   &)
%                                         (   1 <=>;   0  =>;   0  <=;   0 <~>)
%            Maximal formula depth :    7 (   4 avg)
%            Maximal term depth    :    7 (   2 avg)
%            Number of types       :    3 (   2 usr;   0 ari;   2 dat;   0 cdt)
%            Number of type conns  :    7 (   4   >;   3   *;   0   +;   0  <<)
%            Number of predicates  :    2 (   1 usr;   0 prp; 2-2 aty)
%            Number of functors    :    5 (   5 usr;   2 con; 0-2 aty)
%            Number of variables   :   12 (  12   !;   0   ?;  12   :)
% SPC      : TF0_THM_EQU_NAR_DAT

% Comments :
%------------------------------------------------------------------------------
tff(lst_type,type-datatype,
    lst: $tType ).

tff(nat_type,type-datatype,
    nat: $tType ).

tff(nil_type,type-datatype_constructor,
    nil: lst ).

tff(cons_type,type-datatype_constructor,
    cons: ( nat * lst ) > lst ).

tff(zero_type,type-datatype_constructor,
    zero: nat ).

tff(s_type,type-datatype_constructor,
    s: nat > nat ).

tff(app_type,type,
    app: ( lst * lst ) > lst ).

tff(pref_type,type,
    pref: ( lst * lst ) > $o ).

tff(1,axiom,
    ! [R: lst] : ( app(nil,R) = R ) ).

tff(2,axiom,
    ! [A: nat,L: lst,R: lst] : ( app(cons(A,L),R) = cons(A,app(L,R)) ) ).

tff(3,axiom,
    ! [X: lst] : pref(nil,X) ).

tff(4,axiom,
    ! [A: nat,X: lst] : ~ pref(cons(A,X),nil) ).

tff(5,axiom,
    ! [A: nat,B: nat,X: lst,Y: lst] :
      ( pref(cons(A,X),cons(B,Y))
    <=> ( ( A = B )
        & pref(X,Y) ) ) ).

tff(goal,conjecture,
    ! [V0: lst] : ( app(app(app(V0,app(V0,V0)),V0),app(app(app(app(V0,app(V0,V0)),V0),V0),V0)) = app(app(V0,app(app(V0,app(V0,V0)),app(V0,app(V0,app(V0,V0))))),app(V0,V0)) ) ).

%------------------------------------------------------------------------------
