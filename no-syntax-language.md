# no-syntax language

`metaL` is **no-syntax language** very close to the original [[Forth]] but goes further in this way.

* All command text or source code was loaded from a plain text file is treated as a **source stream** of chars, which will be processed left to right.
* the *no-syntax parser* (lexer) **pops** groups of chars from the start of the source stream from the current parsing position **till the first space char** such as space, tabulation of end of the line, and packs these popped chars in a **token**
  * on every lexer call, the source stream will be reduced to the left
* the parsed token can be any literal type (*) defined in the `metaL`: [[Integer]], [[Number]], [[String]], [[Symbol]],..
  * if you use Python implementation of the `metaL` core, you can add your own literal classes and add them into `tokens[]` and `t_yourclass(t)` in the `metaL.py` file

(*) **literal type/class** means that it is any `metaL` class inherited from the [[Frame]] or [[Primitive]] which can be used for object creating by the lexer which matches some string in a source code stream with some pattern (regular expression). If a group of chars like "12345" corresponds to some pattern (say regex for integer number) then this "12345" string will be converted into the literal [[Integer]] object.