# command execution

Let's run the command provided for you by `mlFORTH` vendor:

```
> drop dec # put your commands here
```

![](startup.png)

As you can see, the system starts with the stack initialized by a set of sample objects.
* `<Hello:World>` specially-formed [[Frame]] object (with hacked `type` field)
* `<int:-1>` [[Integer]] number with `type=int` and numeric value `val=-1`
  * screen sizes on cheap mobile phones can be very small, and you'll use `mlFORTH` [[mostly with one hand|go mobile]] in the vertical orientation, so we should use shorter class names to fit dumps on the screen
* `<num:2.3>` floating-point [[Number]] with `type=num` and value `val=2.3f`
* `<num:-400000.0>` [[Number]] defined as `val=-4e+5` (exponential form)
* `<hex:deadbeef>` [[Hex]] machine number `=0xDeadBeef`
* `<bin:1101>` [[Bin]] binary string `=0b1101 (13dec)`
* `<str:some\n\tstring>` [[String]] dumped with specials chars inlined (`\r\n\t`)

### Command Editor

The command editor at the bottom of the screen is a generic *multiline* text editor.

Line **comments** can be prefixed with `#` and `\` chars are equal to Python and classical Forth comments.

**Commands can be entered both in uppercase and lowercase** -- in `mlFORTH` it should be case-insensitive as we use in on mobile with one hand. The command search will be repeated with the second pass with all letters uppercased if it did not find the word as it was written.