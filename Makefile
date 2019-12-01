
.PHONY: png
png: Frame.png Primitive.png Number.png Integer.png

%.png: %.dot
	dot -Tpng -o $@ $<
