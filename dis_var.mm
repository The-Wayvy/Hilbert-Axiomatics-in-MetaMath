$( learning the disjoint variable rule  $)

$c term |- 0 1 ( ) + Sep Triple Chain Good $.

$v A B C x y z w $.

tA $f term A $. 
tB $f term B $.
tC $f term C $.
tx $f term x $.
ty $f term y $. 
tz $f term z $.
tw $f term w $.
zero $a term 0 $.
one $a term 1 $.
pair $a term ( A + B ) $.

${

$d A B $.

sep $a |- Sep A B $.

$}  

${

$d A B C $.
triple $a |- Triple A B C $.

$}

${

$d A B $.
$d B C $.
chain $a |- Chain A B C $.
$}

${

$d A B $.
rh $e |- Sep A B $.
restricted-drop $a |- Good A $.

$}

${

dh $e |- Sep A B $.
drop $a |- Good A $.

$}

$( ********************************************************************** $)

$c var wff Atom all Fresh FormulaSep $.

$v i j ph ps $.

vi $f var i $.

vj $f var j $.

wph $f wff ph $.

wps $f wff ps $.

atom $a wff Atom i $.

all-syntax $a wff ( all i ph ) $. 

${
$d i ph $.
fresh $a |- Fresh i ph $.
$}

${
$d ph ps $.
formula-sep $a |- FormulaSep ph ps $.
$}

$( ********************************************************************** $)

$c string StringSep $.
$v S T $.
ss $f string S $.
st $f string T $.
empty $a string $.
${
$d S T $.
string-sep $a |- StringSep S T $.
$}

$( ********************************************************************** $)

ex01 $p term ( x + x ) $= tx tx pair $.

${

$d x y $.

ex02 $p |- Sep x y $= tx ty sep $.

$}


$(
${

this is not allowed, because a variable cannot be disjoint from itself

$d x x $.

ex02_ $p |- Sep x x $= tx tx sep 

$}
$)

$(

this is not allowed because 
the $a statement of 'sep' requires that x and y be disjoint 
but x and y are not declared to be disjoint in the scope of ex03

ex03 $p |- Sep x y $= tx ty sep $.

$)

$(
this is not allowed because x and x must be disjoint for sep to be applicable
ex04 $p |- Sep x x $= tx tx sep $.
$)

${

$d x y $.

ex05 $p |- Sep ( x + x ) y $= tx tx pair ty sep $.

$}

${

$d x z $.
$d y z $.

ex06 $p |- Sep ( x + y ) z $= tx ty pair tz sep $.

$}

${

$d x z $.
$d x w $.
$d y z $.
$d y w $.

ex07 $p |- Sep ( x + y ) ( z + w ) $= tx ty pair tz tw pair sep $.

$}

$(

not allowed because y and w need to be disjoint

${

$d x z $.
$d x w $.
$d y z $.


ex08 $p |- Sep ( x + y ) ( z + w ) $= tx ty pair tz tw pair sep $.

$}

$)


$(

not allowed because A and B have y in common

${

$d x y $.
$d x z $.
$d y z $.

ex09 $p |- Sep ( x + y ) ( y + z ) $= tx ty pair ty tz pair sep $. 


$}

$)

${

$d x y $.

ex10 $p |- Sep ( x + 0 ) ( y + 0 ) $= tx zero pair ty zero pair sep $. 

$}

ex11 $p |- Sep 0 ( x + y ) $= zero tx ty pair sep $.

ex12 $p |- Sep ( x + y ) 0 $= tx ty pair zero sep $.

ex13 $p |- Sep 0 0 $= zero zero sep $. 

ex14 $p |- Sep 0 1 $= zero one sep $. 

ex15 $p |- Sep ( 0 + 1 ) ( 0 + 1 ) $= zero one pair zero one pair sep $. 

${

$d y x $.
$d x y $.
$d y x $.

ex16 $p |- Sep y x $= ty tx sep $.

$}

${

$d x y z $.

ex17 $p |- Triple x y z $= tx ty tz triple $. 

$}


$(
this doesn't work because A and C are disjoint
but the variables substitued for them : x and y
have not been declared disjoint
${

$d x y $.
$d y z $.

ex18 $p |- Triple x y z $= tx ty tz triple $. 

$}
$)


${

$d x y $.

ex19 $p |- Chain x y x $= tx ty tx chain $.

$}

${

$d A B $.

ex20 $p |- Sep B A $= tB tA sep $. 

$}

ex21 $p |- Sep B 0 $= tB zero sep $.

${

$d z w $.

ex22 $p |- Sep z w $= tz tw ex02 $.

$}


$(
not allowed because ex02 requires x and y to be disjoint
z and w are substituted, but not declared disjoint
ex23 $p |- Sep z w $= tz tw ex02 $.
$)


$(
doesn't work, order of p and d must be flipped
${
ex24 $p |- Sep x y $= tx ty sep $. 
$d x y $.
$}
$)

${
$( weird $)
assumption $e |- Sep x y $.
ex25 $p |- Sep x y $= assumption $.

$}


$(
doesn't work, because x and y need to be disjoint
${
assumption1 $e |- Sep x y $.
ex26 $p |- Sep x y $= tx ty sep $.
$}
$)

${

$d x y $.
hxy $e |- Sep x y $.
ex27 $p |- Good x $= tx ty hxy restricted-drop $.
$}


$(
fails becase x and x aren't disjoint
${
hxx $e |- Sep x x $.
ex28 $p |- Good x $= tx tx hxx restricted-drop $. 
$}
$)

${
hxxx $e |- Sep x x $.
ex28_ $p |- Sep x x $= hxxx $. 
$}

${

$d x y $.

ex29 $p |- Good x $= tx ty tx ty sep drop $. 

$}

ex30 $p |- Good ( z + z ) $= tz tz pair ex29 $. 

ex31 $p |- Good y $= ty ex29 $. 


$(
${
no good, x and y need to be disjoint to use sep 
ex32 $p |- Good x $= tx ty tx ty sep drop $. 
$}
$)

${
$d x y $.
ex33 $p term ( x + y ) $= tx ty pair $.
$}

$(
not allowed because ex33 requires x and y be disjoint
ex34 $p term ( z + z ) $= tz tz ex33 $. 
$)

${
$d x y $.
h35 $e |- Good y $.
ex35 $p |- Good x $= tx ex29 $.
$}


${

ex35_ $p |- Good x $= tx ex29 $.
$}

$(
fails because in ex35 x and y are both mandatory and are disjoint
${
gh $e |- Good z $.
ex36 $p |- Good z $= tz tz gh ex35 $.
$}
$)

$( ****************************************************************************** $)

${
$d i j $.
ex37 $p |- Fresh i Atom j $= vi vj atom fresh $.
$}

${
$d i j $.
ex38 $p |- Fresh i ( all j Atom j ) $= vi vj vj atom all-syntax fresh $.
$}

$(
${
doesn't work, because i and ph must be disjoint, but they share j
ex39 $p |- Fresh j ( all j Atom j ) $= vj vj vj atom all-syntax fresh $.
$}
$)

${
$d i ph $.
ex40 $p |- Fresh i ph $= vi wph fresh $.
$}

$(
not allowed, i and ph must be declared disjoint
ex41 $p |- Fresh i ph $= vi wph fresh $.
$)

${
$d ph ps $.
ex42 $p |- FormulaSep ph ps $= wph wps formula-sep $.
$}

ex43 $p |- StringSep $= empty empty string-sep $.

ex44 $p |- StringSep S $= ss empty string-sep $. 








