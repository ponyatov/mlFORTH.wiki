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

When the system starts, you will see something like this:
![](startup.png)
