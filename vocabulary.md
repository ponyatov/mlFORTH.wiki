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
  * [[SUB]] `( a b -- a+b )`
    * [[-|SUB]]
  * [[MUL]] `( a b -- a+b )`
    * [[*|MUL]]
  * [[DIV]] `( a b -- a+b )`
    * [[/|DIV]]
  * [[POW]] `( a b -- a+b )`
    * [[^|POW]]
  * [[MOD]]
    * [[%|MOD]]
  * [[NEG]]

* number conversion
  * [[INT]]
  * [[FLO]]
  * [[DEC]]
  * [[HEX]]
  * [[BIN]]

* custom parsing & interpreter
  * [[WORD]]
  * [[INTERP]]

* PPS: Personal Planning System
  * [[TASK]]
  * [[PLAN]]
  * [[SHED]]
