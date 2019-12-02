# vocabulary

* [[NOP]] `( -- )` empty command: do nothing

* stack operations
  * [[DUP]] `( a -- a a )` duplicate
  * [[DROP]] `( a b -- a )` delete element
  * [[SWAP]] `( a b -- b a )` swap twos
  * [[OVER]] `( a b -- a b a )` rise subtop
  * [[PRESS]] `( a b -- b )` erase subtop
  * [[.]] `( ... -- )` clean stack

* math
  * [[ADD]] `( a b -- a+b )`
    * [[+|ADD]]
  * [[SUB]] `( a b -- a-b )`
    * [[-|SUB]]
  * [[MUL]] `( a b -- a*b )`
    * [[*|MUL]]
  * [[DIV]] `( a b -- a/b )`
    * [[/|DIV]]
  * [[POW]] `( a b -- a^b )`
    * [[^|POW]]
  * [[MOD]] `( a b -- a%b )`
    * [[%|MOD]]
  * [[NEG]]

* number conversion
  * [[INT]] `( num:n -- int:n )` to [[Integer]]
  * [[FLO]] `( int:n -- num:n )` to [[Number]]
  * [[DEC]] `( hex:n -- int:n )` to decimal [[Integer]]
  * [[HEX]] `( int:n -- hex:n )` to [[Hex]]adecimal machine number
  * [[BIN]] `( int:n -- bin:n )` to [[Bin]]nary string

* custom parsing & interpreter
  * [[WORD]] `( -- token )` parse next token
  * [[INTERP]] `( str:cmd -- ... )` run text command in interpreter

* PPS: Personal Planning System
  * [[TASK]] `( sym:name -- task:name )` create named [[Task]]
  * [[PLAN]] `( sym:name -- plan:name )` create named [[Plan]]
  * [[SHED]] `( sym:name -- shed:name )` create named [[Sheduler]]
