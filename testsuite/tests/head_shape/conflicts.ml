(* TEST
   flags="-dheadshape";
   expect;
*)

type t = int
[%%expect{|
shape of t: {imm = Any; blocks = [];}
type t = int
|}]

type u =
  | Block of bool
  | Constant
  | Int of t [@unboxed]
[%%expect{|
Lines 1-4, characters 0-23:
1 | type u =
2 |   | Block of bool
3 |   | Constant
4 |   | Int of t [@unboxed]
Error: Constructors Constant and Int have overlapping representations.
         shape of Constant: [imm 0] shape of Int: [int]
         ambiguous head: immediate 0
|}]


type v =
  | Bool of bool
  | Maybe_int of int option [@unboxed]
[%%expect{|
Lines 1-3, characters 0-38:
1 | type v =
2 |   | Bool of bool
3 |   | Maybe_int of int option [@unboxed]
Error: Constructors Bool and Maybe_int have overlapping representations.
         shape of Bool: [constructor ~tag:0 ~size:1]
         shape of Maybe_int: [imm 0; constructor ~tag:0 ~size:1]
         ambiguous head: block of tag 0 and size 1
|}]


type ext = [ `A | `B of int ]

type w =
  | Bool of bool
  | Ext of ext [@unboxed]
[%%expect{|
shape of ext: {imm = Any; blocks = [0];}
type ext = [ `A | `B of int ]
Lines 3-5, characters 0-25:
3 | type w =
4 |   | Bool of bool
5 |   | Ext of ext [@unboxed]
Error: Constructors Bool and Ext have overlapping representations.
         shape of Bool: [constructor ~tag:0 ~size:1]
         shape of Ext: [polymorhic_variant ~has_consts:true ~has_nonconsts:true]
         ambiguous head: block of tag 0 and size 1
|}]

type x =
  | Bool of bool [@unboxed]
  | Ext of ext [@unboxed]
[%%expect{|
Lines 1-3, characters 0-25:
1 | type x =
2 |   | Bool of bool [@unboxed]
3 |   | Ext of ext [@unboxed]
Error: Constructors Bool and Ext have overlapping representations.
         shape of Bool: [imm 0; imm 1]
         shape of Ext: [polymorhic_variant ~has_consts:true ~has_nonconsts:true]
         ambiguous head: immediate 0
|}]

type y =
  | Array of int array [@unboxed]
  | Ext of ext [@unboxed]
[%%expect{|
Lines 1-3, characters 0-25:
1 | type y =
2 |   | Array of int array [@unboxed]
3 |   | Ext of ext [@unboxed]
Error: Constructors Array and Ext have overlapping representations.
         shape of Array: [array]
         shape of Ext: [polymorhic_variant ~has_consts:true ~has_nonconsts:true]
         ambiguous head: block of tag 0
|}]


(* There is *no* conflict between Single and Double,
   thanks to our tracking of size/arity *)
type 'a solution =
  | Zero
  | Single of 'a
  | Double of 'a pair [@unboxed]
and 'a pair = 'a * 'a
[%%expect{|
shape of _ solution: {imm = [0]; blocks = [0 size [1; 2]];}
shape of _ pair: {imm = []; blocks = [0 size [2]];}
type 'a solution = Zero | Single of 'a | Double of 'a pair [@unboxed]
and 'a pair = 'a * 'a
|}]


type benign_cycle =
  | Cycle of benign_cycle [@unboxed]
[%%expect{|
shape of benign_cycle: {imm = Any; blocks = Any;}
type benign_cycle = Cycle of benign_cycle [@unboxed]
|}]


type bad_cycle =
  | Case
  | Cycle of bad_cycle [@unboxed]
[%%expect{|
Lines 1-3, characters 0-33:
1 | type bad_cycle =
2 |   | Case
3 |   | Cycle of bad_cycle [@unboxed]
Error: This type declaration is non-separated, it may contain both float and
       non-float values.
|}]
