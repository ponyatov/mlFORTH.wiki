# Forth

`Forth` is a very simple stack-based programming language and command-line environment developed primarily for industrial hardware control (radiotelescope equipment) by Charles "Chuck" Moore in the end of 70th. Forth now is bad as a general-purpose programming language, but it is still unbeatable for embedded devices and command-line interface.

* https://www.forth.com/starting-forth/
* https://en.wikipedia.org/wiki/Forth_(programming_language)

The `mlFORTH` does not follow any `Forth` standards and uses its own "[[no-syntax language]]" and computation model taken from the `metaL`:
* all elements are objects inherited from the **extended [[Frame]] model**
* there is no direct memory addressing: addresses are a string [[Symbol]]s (names) in the [[VM]] virtual machine instance
* stack and vocabulary resides in a global [[VM]]
* all objects are composite including [[Primitive]] ones are made such to follow *uniform data interface*
* any group of linked objects forms *directed frame hypergraph* as a *generic knowledge representation*

next: [[no-syntax language]]