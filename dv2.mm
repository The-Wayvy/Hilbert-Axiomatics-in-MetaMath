$( dis var 2 $)



$c name net idle pin ( ) ; [ ] | hide |- OK $.

$v A B C X Y Z W i j k $.

ni $f name i $.
nj $f name j $.
nk $f name k $. 

a $f net A $.
b $f net B $.
c $f net C $.
x $f net X $.
y $f net Y $.
z $f net Z $.
w $f net W $.

unit $a net idle $.

blank $a net $.

netpin $a net pin i $.

seq $a net ( A ; B ) $.

par $a net [ A | B ] $.

nethide $a net ( hide i A ) $.

${
$d A B $.
lay $a |- OK [ A | B ] $.
$}

${
$d A B C $.
bank $a |- OK [ [ A | B ] | C ] $.
$}

${
$d A B $.
$d B C $.
run $a |- OK ( ( A ; B ) ; C ) $.
$}

${
$d i A $.
port $a |- OK [ pin i | A ] $.
$}

${
hL $e |- OK [ A | B ] $.
take $a |- OK A $.
$}

${
$( the d statement here seems unnecessary you can't provide the e without ding the e $)
$d A B $.
hP $e |- OK [ A | B ] $.
pick $a |- OK A $.
$}

${
$( we can make OK ( ( A ; B ) ; C ) in two steps assuming OK A , OK B , OK C . $)
$( but we can also make it using one step of run assuming d A B . d B C . $)
hA $e |- OK A $.
hB $e |- OK B $.
link $a |- OK ( A ; B ) $.
$}

${
$( this seems like a weaker version of lay $)
$d A B $.
h1 $e |- OK A $.
h2 $e |- OK B $.
join $a |- OK [ A | B ] $.
$}

${
$d A B $.
u1 $e |- OK A $.
u2 $e |- OK B $.
relay $a |- OK idle $.
$}

$( ***************************************************************************************************** $)

q01 $p net [ X | X ] $= x x par $.

${
$d X Y $.
q02 $p |- OK [ X | Y ] $= x y lay $.
$}

$( doesn't work as lay contains a d x y .  
q03 $p |- OK [ Y | X ] $= y x lay $.
$)

${
$d X Y $.
q04 $p |- OK [ ( X ; X ) | Y ] $= x x seq y lay $.
$}

$( doesn't work as lay requires d A B . 
q05 $p |- OK [ X | X ] $= x x lay $.
$)

${
$d Y X $. $d X Y $. $d Y X $.
q06 $p |- OK [ Y | X ] $= y x lay $. 
$}

${
$( should work $)
$d X Z $. $d Y Z $.
q07 $p |- OK [ ( X ; Y ) | Z ] $= x y seq z lay $.
$}

$(
${
 wont work cuz y and w must be distinct 
$d X Z $.
$d X W $.
$d Y Z $.
q08 $p |- OK [ ( X ; Y ) | ( Z ; W ) ] $= x y seq z w seq lay $.
$}
$)

${
$d X Z $.
$d X W $.
$d Y Z $.
$d Y W $.
q09 $p |- OK [ ( X ; Y ) | ( Z ; W ) ] $= x y seq z w seq lay $.
$( works $)
$}

$(
${
$d X Y Z $.
q10 $p |- OK [ ( X ; Y ) | ( Y ; Z ) ]
$= x y seq y z seq lay $.
 this doesn't work because Y can't be disjoint from Y 
$}
$)

${
$( works because idle is a constant not a variable $)
$d X Y $.
q11 $p |- OK [ ( idle ; X ) | ( idle ; Y ) ] $= unit x seq unit y seq lay $.
$}

$( works $)
q12 $p |- OK [ ( idle ; idle ) | ( idle ; idle ) ] $= unit unit seq unit unit seq lay $.

$( works because no variables are substituted for B $)
q13 $p |- OK [ X | idle ] $= x unit lay $. 

$( works $)
q14 $p |- OK [ idle | ( X ; Y ) ] $= unit x y seq lay $.

$( works $)
q15 $p |- OK [ idle | ( idle ; idle ) ] $= unit unit unit seq lay $.

$( works $)
q16 $p |- OK [ | ] $= blank blank lay $. 

$( works $)
q17 $p |- OK [ X | ] $= x blank lay $. 

$( no, x and x can't be disjoint but lay requires it 
q18 $p |- OK [ ( X ; idle ) | ( idle ; X ) ] 
$= x unit seq unit x seq lay $. 
$)

$( works $)
${
$d X Y Z $.
q19 $p |- OK [ [ X | Y ] | Z ] $= x y z bank $.
$}

$( no cuz X and Z must be disjoint 
${
$d X Y $. 
$d Y Z $.
q20 $p |- OK [ [ X | Y ] | Z ] $= x y z bank $.
$}
$)

$( works $)
${
$d X Y $.
q21 $p |- OK ( ( X ; Y ) ; X ) $= x y x run $.
$}

$( works $)
q22 $p |- OK ( ( X ; ) ; X ) $= x blank x run $.

$( works $)
${
$d A B $.
q23 $p |- OK [ B | A ] $= b a lay $.
$}

$( works $)
q24 $p |- OK [ B | idle ] $= b unit lay $.


$( works $)
${
$d Z W $.
q25 $p |- OK [ Z | W ] $= z w q02 $. 
$}

$( doesnt work because z and w werent declared disjoint 
q26 $p |- OK [ Z | W ] $= z w q02 $.
$)

$( no works cuz d after the proof's conclusion 
${
q27 $p |- OK [ X | Y ] $= x y lay $.
$d X Y $.
$}
$)

$( works $)
${
$d X Y $.
${
q28 $p |- OK [ X | Y ] $= x y lay $.
$}
$}

$( no work cuz not in same scope 
${ $d X Y $. $}
${ q29 $p |- OK [ X | Y ] $= x y lay $. $}
$)

${
h30 $e |- OK [ X | X ] $.
q30 $p |- OK [ X | X ] $= h30 $.
$}

${
h31 $e |- OK [ X | Y ] $.
q31 $p |- OK [ X | Y ] $= h31 $.
$}

$( works $)
${
$d X Y $.
h32 $e |- OK [ X | Y ] $.
q32 $p |- OK X $= x y h32 pick $.
$}

$( no cuz pick requires x and y to be disjoint 
${
h33 $e |- OK [ X | X ] $.
q33 $p |- OK X $= x x h33 pick $.
$}
$)

${
$d X Y $.
q34 $p |- OK X $= x y x y lay take $.
$}

$( no , lay requires disjoint x and y 
q35 $p |- OK X $= x y x y lay take $.
$)

$( works
only one variable of the d statement for 34 is a mandatory variable
so it is ok for q36 to not declare x and y disjoint
$)
${
q36 $p |- OK ( Y ; Y ) $= y y seq q34 $.
$}

$( works $)
q37 $p |- OK Y $= y q34 $.

$( works, d is extra but fine $)
${
$d X Y $.
q38 $p net ( X ; Y ) $= x y seq $.
$}

$( no x and y must be distinct 
q39 $p net ( Z ; Z ) $= z z q38 $.
$)

$( yes , though d is extra $)
${
$d X Y $.
h40 $e |- OK Y $.
q40 $p |- OK X $= x q34 $. 
$}

$( no , because q40 requires d x y 
${
h41 $e |- OK Z $. 
q41 $p |- OK Z $= z z h41 q40 $.
$}
$)

$( works $)
${
$d X Y $.
h42a $e |- OK X $.
h42b $e |- OK Y $. 
q42 $p |- OK idle $= x y h42a h42b relay $.
$}

$( works $)
${
$d i j $.
q43 $p |- OK [ pin i | pin j ] $= ni nj netpin port $. 
$}

$( works $)
${
$d i j $.
q44 $p |- OK [ pin i | ( hide j pin j ) ] $= ni nj nj netpin nethide port $.
$}

$( fails because port requires a d for i and A 
q45 $p |- OK [ pin j | ( hide j pin j ) ] $= nj nj nj netpin nethide port $. 
$)

${
$d k X $.
q46 $p |- OK [ pin k | X ] $= nk x port $.
$}

$( no, port requires d 
q47 $p |- OK [ pin k | X ] $= nk x port $.
$)

$( works $)
${
$d i Y $.
$d X Y $.
q48 $p |- OK [ ( hide i X ) | Y ] $= ni x nethide y lay $.
$}

$( ******* $)

$( 49 , works 
$d X Y Z $.
$)

$( 50 no each var can only appear once
$d X Y X $.
$)

$( 51 no, idle is a constant 
$d X idle $.
$)

$( 52, yes, var of diff types can be declared disjoint $)
$d i X $.

$( 53 , no , at least two vars must be listed 
$d X $.
$)

$( 54, no t doesn't exist in the scope where d is applied 
${ $v t $. $}
$d X t $.
$)

$( works $)
${
$d X Y Z $.
h55 $e |- OK Z $.
q55 $p |- OK [ [ X | Y ] | Z ] $= x y par z x y lay h55 join $.
$}

$( fails, lay requires that x and y be disjoint 
${
$d X Z $.
$d Y Z $.
h56 $e |- OK Z $.
q56 $p |- OK [ [ X | Y ] | Z ] $= x y par z x y lay h56 join $.
$}
$)

$( fail, join requires x and z to be different 
${
$d X Y $.
$d Y Z $.
h57 $e |- OK Z $.
q57 $p |- OK [ [ X | Y ] | Z ] $= x y par z x y lay h57 join $.
$}
$)

$( works $)
${
$d X Y $.
h58 $e |- OK $.
q58 $p |- OK [ [ X | Y ] | ] $= x y par blank x y lay h58 join $.
$}

$( works $)
${
$d X Y Z $.
h59 $p |- OK [ [ X | Y ] | [ Z | idle ] ] $= x y par z unit par x y lay z unit lay join $.
$}

$( no , join would require y and y to differ 
${
$d X Y Z $.
h60 $p |- OK [ [ X | Y ] | [ Y | idle ] ] $= x y par y unit par x y lay y unit lay join $.
$}
$)

$( works , also , Y can be removed from d $)
${
$d X Y Z $. 
h61 $e |- OK Y $.
q61 $p |- OK ( X ; Y ) $= x y x z x z lay take h61 link $.
$}

$( works $)
${
$d Z W $.
h62 $e |- OK W $.
q62 $p |- OK ( Z ; W ) $= z w h62 q61 $.
$}

$( no , q61 requires z and z to be disjoint 
${
h63 $e |- OK Z $.
q63 $p |- OK ( Z ; Z ) $= z z h63 q61 $.
$}
$)

$( works $)
${
h64 $e |- OK X $.
q64 $p |- OK ( X ; X ) $= x x h64 h64 link $.
$}

$( no , join requires that x and x be disjoint 
${
h65 $e |- OK X $.
q65 $p |- OK [ X | X ] $= x x h65 h65 join $.
$}
$)

$( no , relay demands that x and x be disjoint 
${
h66 $e |- OK X $.
q66 $p |- OK idle $= x x h66 h66 relay $.
$}
$)

${
$d X Y $.
q67 $p |- OK ( [ X | Y ] ; [ Y | X ] ) $= x y par y x par x y lay y x lay link $.
$}

${
$d X Y $.
h68a $e |- OK X $.
h68b $e |- OK Y $.
q68 $p |- OK [ ( X ; X ) | Y ] $= x x seq y lay $.
$}

${
$d X Y $.
h68a_ $e |- OK X $.
h68b_ $e |- OK Y $.
q68_ $p |- OK [ ( X ; X ) | Y ] $= x x seq y   x x h68a_ h68a_ link   h68b_    join $.
$}

${

$d X Y $.

$d X Z $.
$d X W $.
$d Y Z $.
$d Y W $.

h69 $e |- OK ( Z ; W ) $.
q69 $p |- OK [ [ X | Y ] | ( Z ; W ) ] $= x y par z w seq x y lay h69 join $.
$}


${
$d Z W $.
h70 $e |- OK W $.
g70 $e |- OK idle $.
q70 $p |- OK [ ( Z ; W ) | idle ] $= z w seq unit    z w h70 q61  g70  join $.

$}





















