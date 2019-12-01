# data stack

`metaL` is a *stack language*: most manipulations with any data must be done on a stack.

As it was described before in the [[no-syntax language]] section, `metaL` program is just a sequence of any words, it looks like:
```
> this command is program too -- just a sequence of any words
```
When you'll run this command, 
* the `metaL` interpreter take the first **word** `this`, 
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

