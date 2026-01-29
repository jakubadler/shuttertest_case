STLS = bottom.stl top.stl face.stl
LIBS = case.scad
FN = 64

%.stl: %.scad ${LIBS}
	openscad -D '$$fn=${FN}' -o $@ $<

all: ${STLS}
clean: rm -f ${STLS}

.PHONY: all clean
