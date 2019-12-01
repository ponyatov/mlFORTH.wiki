# no-syntax language

`metaL` is **no-syntax language** very close to the original [[Forth]] but goes further in this way.

* All command text or source code was loaded from a plain text file is treated as a **source stream** of chars, which will be processed left to right.
* the *no-syntax parser* (lexer) **pops** groups of chars from the start of the source stream from the current parsing position **till the first space char** such as space, tabulation of end of the line, and packs these popped chars in a **token**
  * on every lexer call, the source stream will be reduced to the left