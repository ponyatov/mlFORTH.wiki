# no-syntax language

`metaL` is **no-syntax language** very close to the original [[Forth]] but goes further in this way.

* All command text or source code was loaded from a plain text file is treated as a **source stream** of chars, which will be processed left to right.
* the *no-syntax parser* (lexer) **pops** groups of chars from the start of the source stream **till the first space char** such as space, tabulation of end of the line, and packs these popped chars in a **token**
  * on every lexer call, the source stream will be reduced to the left
* the parsed token can be any literal type (*) defined in the `metaL`: [[Integer]], [[Number]], [[String]], [[Symbol]],.. (**)
* from the viewpoint of the language user, the command (source code) consists of a sequence of separate **word**s -- group of any non-space chars (`word -> token`)
  * each word will be parsed and executed one by one -- *parsing does not continue until the previous word was not executed*
  * most literals such as strings and numbers will be executed by pushing itself into the interpreter **data stack** (see next) as is without any modifications
  * the execution of a parsed [[Symbol]] will be a bit complex -- the interpreter will do the *lookup* in **vocabulary** and then *execute found object*
  * the `metaL` system starts with some set of words in the vocabulary, some of them were defined in machine code, Java, Python, etc
* in `metaL` there is no-syntax or predefined words in the vocabulary
  * *there are no* loops, switches, function definitions or other such *syntax constructs* with curly parens, begin/end, etc
  * *there are no predefined words*, they can be freely selected by the system vendor -- it is only the question of user experience and need of program/command portability between multiple system versions to have some set of "standard" words in a vocabulary

(*) **literal type/class** means that it is any `metaL` class inherited from the [[Frame]] or [[Primitive]] which can be used for object creating by the lexer which matches some string in a source code stream with some pattern (regular expression). If a group of chars like "12345" corresponds to some pattern (say regex for integer number) then this "12345" string will be converted into the literal [[Integer]] object.

(**) If you use Python implementation of the `metaL` core, you can add your own literal classes and add them into `tokens[]` and `t_yourclass(t)` in the `metaL.py` file
