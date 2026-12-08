(* TEST
   flags="-dheadshape";
   flat-float-array;
   expect;
*)

type my_int = int
[%%expect{|
shape of my_int: [int]
type my_int = int
|}]

type my_char = char
[%%expect{|
shape of my_char: [int]
type my_char = char
|}]

type my_bool = bool
[%%expect{|
shape of my_bool: [imm 0; imm 1]
type my_bool = bool
|}]

type my_string = string
[%%expect{|
shape of my_string: [string]
type my_string = string
|}]

type my_float = float
[%%expect{|
shape of my_float: [float]
type my_float = float
|}]

type 'a my_array = 'a array
[%%expect{|
shape of _ my_array: [array]
type 'a my_array = 'a array
|}]

type my_floatarray = floatarray
[%%expect{|
shape of my_floatarray: [floatarray]
type my_floatarray = floatarray
|}]

type my_int32 = int32
[%%expect{|
shape of my_int32: [int; custom ~size:1]
type my_int32 = int32
|}]

type my_int64 = int64
[%%expect{|
shape of my_int64: [int; custom ~size:1]
type my_int64 = int64
|}]

type my_nativeint = nativeint
[%%expect{|
shape of my_nativeint: [int; custom ~size:1]
type my_nativeint = nativeint
|}]

type my_exn = exn
[%%expect{|
shape of my_exn: [extensible_variant]
type my_exn = exn
|}]

type 'a my_option = 'a option
[%%expect{|
shape of _ my_option: [imm 0; constructor ~tag:0 ~size:1]
type 'a my_option = 'a option
|}]

type 'a my_list = 'a list
[%%expect{|
shape of _ my_list: [imm 0; constructor ~tag:0 ~size:2]
type 'a my_list = 'a list
|}]

type 'a homemade_option = None | Some of 'a
[%%expect{|
shape of _ homemade_option: [imm 0; constructor ~tag:0 ~size:1]
type 'a homemade_option = None | Some of 'a
|}]
type 'a homemade_list = Nil | Cons of 'a * 'a list
[%%expect{|
shape of _ homemade_list: [imm 0; constructor ~tag:0 ~size:2]
type 'a homemade_list = Nil | Cons of 'a * 'a list
|}]

type abstract
[%%expect{|
shape of abstract: [any]
type abstract
|}]

type lazy_int = int Lazy.t
[%%expect{|
shape of lazy_int: [lazy [int]]
type lazy_int = int Lazy.t
|}]

type lazy_option = int option Lazy.t
[%%expect{|
shape of lazy_option: [lazy [imm 0; constructor ~tag:0 ~size:1]]
type lazy_option = int option Lazy.t
|}]

type some_object = < x : int; y : int >
[%%expect{|
shape of some_object: [object]
type some_object = < x : int; y : int >
|}]

type abstract [@@shape [int; constructor 0; constructor 1 ~size:2]]
[%%expect{|
shape of abstract: [int; constructor ~tag:0; constructor ~tag:1 ~size:2]
type abstract [@@shape [int; constructor ~tag:0; constructor ~tag:1 ~size:2]]
|}]

