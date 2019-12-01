# **extended `Frame` model**

[[Marvin Minsky]]'s frame model was selected from a longtime analysis of available approaches to knowledge representation and reasoning both for science and engineering knowledge (as a target domain), including software design (via automated code synthesis).
This object model lets to *mix the use* of **string-keyed slots** and an **ordered container** *in a single data entity*, providing the best variant for representing data structures widely used in computer language translation and compiler design.

All data classes in the `mlFORTH`/`metaL` system are inherited from the base uniform [[Frame]] class, implements **uniform interface** for generic data/knowledge representation:

```py
class Frame:
    def __init__(self,V):
        # type/class tag (required for PLY parser library)
        self.type = self.__class__.__name__.lower()
        # scalar value
        self.val  = V
        # slots = attributes = string-keyed associative array
        self.slot = {}
        # nested elements = vector = stack = queue
        self.nest = []
```
* **type** field indicated every object type in runtime. Not all languages has an ability to track object classes (C++), so this field is required to be implemented obviously as data field for portability. Many languages has predefined word `type` so it should be renamed to `typ` (in Python we don't renamed it to be compatible with [[PLY]] parser library).
* **val** scalar value for any primitive _data type of implementation language_, the text [[String]] is mostly universal data type

The pair of `<type:value>` or `<T:V>` in short is the simplest text form to identify and represent any data object. While strings are the most universal data type that can represent anything, we also need to know the type to distinct multiple semantics different for [[String]], [[Symbol]], and textual representation of [[Number]]s.

* **slot** holds other objects indexed by names
* **nest** required for any ordered storage

### Generic Data & Knowledge Representation

* all data elements in the `metaL` language core are objects inherited from this *extended Frame model* originated from [[Marvin Minsky]] ideas
* all objects are composite including [[Primitive]] ones are made such to follow **uniform data interface**
* any group of linked objects forms *directed frame hypergraph* as a **generic knowledge representation**
* there is no direct memory addressing: addresses are a string [[Symbol]]s (names) in the [[VM]] virtual machine instance
* Forth-like stack and vocabulary resides in a global [[VM]]

### [[Frame]]-inherited classes:
  * [[Primitive]]
    * [[Symbol]]
    * [[String]]
    * [[Number]]
      * [[Integer]]
        * [[Hex]]
        * [[Bin]]

![](Frame.png)
