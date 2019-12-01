# data stack

`metaL` is a *stack language*: most manipulations with any data must be done on a stack.

As it was described before in the [[no-syntax language]] section, `metaL` program is just a sequence of any words, it looks like:
```
> this command is program too -- just a sequence of any words
```
When you'll run this command, 
* the `metaL` interpreter takes the first **word** `this`, 
* do *lookup* in system **vocabulary**, and 
* stops with error -- the system does now know what `this` means

When the system starts, you will see something like this:<p>

![](startup.png)

The screen is divided into two areas: 
1. top larger space shows the state of the current [[VM]] ([[Forth]] Virtual Machine)
2. CLI: command-line form at the bottom of the screen

(*) CLI means \[C\]ommand \[L\]ine \[I\]nterface, commands which we run in CLI will be prefixed with a `>` sign

The displayed state of any object we'll call **dump**, so when the system starts, the dump of the system itself will be shown. You can scroll this VM dump by sliding it up and down on your touch screen:

![](metaL.png)

You can find details on why this system dump looks like this in [[VM]] and [[Frame]] pages. In short, the dump of any object contains these sections:

```
<T:V> @header
    <slot{} part>
    0: <optional nest[] part>
```
* `<T:` shows what **type** the object has (lowercased class name)
* `:V>` **name** of object, can be number or string value for [[Primitive]]s
* `slot{}` is a string-keyed associative array, which binds slot names to other objects (references)
  * each **slot** is dumped with **slot key** (slot's own name, not `:V>` value of the referenced object)
    * followed by the dump of the referenced object (recursion)
  * in terms of the [[Forth]] language `slot{}` is an object **vocabulary**, where interpreter do the **lookup** and runs **word definition** by its name used in your command/program
* `nest[]` is an ordered data collection, mixes list/vector, stack and queue behavior
  * in terms of the [[Forth]], this is a **data stack**, which *rises from top to bottom in the dump*

next: [[command execution]]
