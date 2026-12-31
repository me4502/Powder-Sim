SOURCES := $(wildcard src/*.c src/elements/*.c)
HEADERS := $(wildcard includes/*.h)
OBJS := $(patsubst src/%.c,build/obj/%.o,$(SOURCES))

CFLAGS := -w -std=c99 -fcommon -D_POSIX_C_SOURCE=200112L -DLUACONSOLE -DGRAVFFT -Iincludes/ -D_GNU_SOURCE -IGLU -DPIX32OGL -DPIXALPHA
OFLAGS := -O3 -ffast-math -ftree-vectorize -funsafe-math-optimizations
LFLAGS_5 := -lpthread -lSDL -lfftw3f -lm -lbz2 -lX11 -llua5.1 -lrt
LFLAGS := -lpthread -lSDL -lfftw3f -lm -lbz2 -lX11 -llua -lrt
LFLAGS_X := -lm -lbz2 -lSDLmain
LFLAGS_WIN := -lmingw32 -lgnurx -lws2_32 -lSDLmain -lpthread -lSDL -lfftw3f -lm -lbz2 -llua
MFLAGS_SSE3 := -march=native -DX86 -DX86_SSE3 -msse3
MFLAGS_SSE2 := -march=native -DX86 -DX86_SSE2 -msse2
MFLAGS_SSE := -march=native -DX86 -DX86_SSE
FLAGS_DBUG := -Wall -pg -g
COMPILER := gcc
LINUX_TARG := powder-64-sse2 powder-sse powder-sse2
WIN32_TARG := powder-sse.exe powder-sse2.exe
WIN64_TARG := powder-64-sse2.exe powder-64-sse3.exe

CC := gcc
CC_WIN := i686-w64-mingw32-gcc
WIN_RES := i686-w64-mingw32-windres
CC_WIN64 := x86_64-w64-mingw32-gcc
WIN64_RES := x86_64-w64-mingw32-windres
WIN64_STRIP := x86_64-w64-mingw32-strip

powder-lua: build/powder-lua
powder: build/powder
powder-debug: build/powder-debug
powder-sse3: build/powder-sse3
powder-sse2: build/powder-sse2
powder-sse: build/powder-sse
powder-sse3-opengl: build/powder-sse3-opengl
powder-64-sse3: build/powder-64-sse3
powder-64-sse2: build/powder-64-sse2
powder-debug-64: build/powder-debug-64
powder-64-sse3-opengl: build/powder-64-sse3-opengl
powder-sse3.exe: build/powder-sse3.exe
powder-sse2.exe: build/powder-sse2.exe
powder-sse.exe: build/powder-sse.exe
powder-64-sse2.exe: build/powder-64-sse2.exe
powder-64-sse3.exe: build/powder-64-sse3.exe

# general compiler flags
build/powder build/powder-lua: CFLAGS += -DINTERNAL -DLIN64 $(OFLAGS)
build/powder-debug: CFLAGS += -m32 -DLIN32 $(FLAGS_DBUG)
build/powder-sse3 build/powder-sse2 build/powder-sse build/powder-sse3-opengl: CFLAGS += -m32 -DLIN32 $(OFLAGS)
build/powder-64-sse3 build/powder-64-sse2 build/powder-64-sse3-opengl: CFLAGS += -m64 -DLIN64 $(OFLAGS)
build/powder-debug-64: CFLAGS += -m64 -DLIN64 $(FLAGS_DBUG)
build/powder-sse3.exe build/powder-sse2.exe build/powder-sse.exe: CFLAGS += -mwindows -DWIN32 $(OFLAGS)
build/powder-64-sse2.exe build/powder-64-sse3.exe: CFLAGS += -mwindows -DWIN32 $(OFLAGS) -march=x86-64 -mtune=generic
build/powder-64-sse3-opengl build/powder-sse3-opengl: CFLAGS += -DOGLR -DPIX32OGL -DPIXALPHA

# SSE flags:
build/powder build/powder-sse3 build/powder-sse3-opengl build/powder-64-sse3 build/powder-64-sse3-opengl build/powder-debug build/powder-debug-64 build/powder-sse3.exe build/powder-lua: CFLAGS += -march=native -DX86 -DX86_SSE3 -msse3
build/powder-64-sse3: CFLAGS += -march=x86-64 -mtune=generic -msse3
build/powder-64-sse3: LDFLAGS += -Wl,--disable-new-dtags -Wl,-rpath,'$$ORIGIN'
build/powder-sse2 build/powder-64-sse2 build/powder-sse2.exe: CFLAGS += -march=native -DX86 -DX86_SSE2 -msse2
build/powder-64-sse2.exe: CFLAGS += -DX86 -DX86_SSE2 -msse2
build/powder-64-sse3.exe: CFLAGS += -DX86 -DX86_SSE3 -msse3
build/powder-sse build/powder-sse.exe: CFLAGS += -march=native -DX86 -DX86_SSE

# libs:
build/powder-lua : LIBS += $(LFLAGS)
build/powder build/powder-debug build/powder-sse3 build/powder-sse2 build/powder-sse build/powder-64-sse3 build/powder-64-sse2 build/powder-64-sse3-opengl: LIBS += $(LFLAGS_5)
build/powder-64-sse3-opengl: LIBS += -lGL -lGLU -DOpenGL
build/powder-sse3.exe build/powder-sse2.exe build/powder-sse.exe: LIBS += $(LFLAGS_WIN)
build/powder-64-sse3-opengl build/powder-sse3-opengl: LIBS += -lGL

# extra windows stuff
build/powder-sse3.exe build/powder-sse2.exe build/powder-sse.exe: EXTRA_OBJS += build/obj/powder-res.o
build/powder-sse3.exe build/powder-sse2.exe build/powder-sse.exe: CC := $(CC_WIN)
build/powder-sse3.exe build/powder-sse2.exe build/powder-sse.exe: build/obj/powder-res.o
build/powder-64-sse2.exe: LIBS += $(LFLAGS_WIN)
build/powder-64-sse2.exe: EXTRA_OBJS += build/obj/powder-res-64.o
build/powder-64-sse2.exe: CC := $(CC_WIN64)
build/powder-64-sse2.exe: build/obj/powder-res-64.o
build/powder-64-sse3.exe: LIBS += $(LFLAGS_WIN)
build/powder-64-sse3.exe: EXTRA_OBJS += build/obj/powder-res-64.o
build/powder-64-sse3.exe: CC := $(CC_WIN64)
build/powder-64-sse3.exe: build/obj/powder-res-64.o

build/powder: $(patsubst build/obj/%.o,build/obj/%.powder.o,$(OBJS))
	$(CC) $(CFLAGS) $(LDFLAGS) $(EXTRA_OBJS) $(patsubst build/obj/%.o,build/obj/%.powder.o,$(OBJS)) $(LIBS) -o $@ -ggdb
build/obj/%.powder.o: src/%.c $(HEADERS)
	$(CC) -c $(CFLAGS) -o $@ $< -ggdb 
build/powder-lua: $(patsubst build/obj/%.o,build/obj/%.powder-lua.o,$(OBJS))
	$(CC) $(CFLAGS) $(LDFLAGS) $(EXTRA_OBJS) $(patsubst build/obj/%.o,build/obj/%.powder-lua.o,$(OBJS)) $(LIBS) -o $@ -ggdb
build/obj/%.powder-lua.o: src/%.c $(HEADERS)
	$(CC) -c $(CFLAGS) -o $@ $< #-ggdb 
build/powder-debug: $(patsubst build/obj/%.o,build/obj/%.powder-debug.o,$(OBJS))
	$(CC) $(CFLAGS) $(LDFLAGS) $(EXTRA_OBJS) $(patsubst build/obj/%.o,build/obj/%.powder-debug.o,$(OBJS)) $(LIBS) -o $@
build/obj/%.powder-debug.o: src/%.c $(HEADERS)
	$(CC) -c $(CFLAGS) -o $@ $<

build/powder-sse3: $(patsubst build/obj/%.o,build/obj/%.powder-sse3.o,$(OBJS))
	$(CC) $(CFLAGS) $(LDFLAGS) $(EXTRA_OBJS) $(patsubst build/obj/%.o,build/obj/%.powder-sse3.o,$(OBJS)) $(LIBS) -o $@
	strip $@
build/obj/%.powder-sse3.o: src/%.c $(HEADERS)
	$(CC) -c $(CFLAGS) -o $@ $<

build/powder-sse2: $(patsubst build/obj/%.o,build/obj/%.powder-sse2.o,$(OBJS))
	$(CC) $(CFLAGS) $(LDFLAGS) $(EXTRA_OBJS) $(patsubst build/obj/%.o,build/obj/%.powder-sse2.o,$(OBJS)) $(LIBS) -o $@
	strip $@
build/obj/%.powder-sse2.o: src/%.c $(HEADERS)
	$(CC) -c $(CFLAGS) -o $@ $<

build/powder-sse: $(patsubst build/obj/%.o,build/obj/%.powder-sse.o,$(OBJS))
	$(CC) $(CFLAGS) $(LDFLAGS) $(EXTRA_OBJS) $(patsubst build/obj/%.o,build/obj/%.powder-sse.o,$(OBJS)) $(LIBS) -o $@
	strip $@
build/obj/%.powder-sse.o: src/%.c $(HEADERS)
	$(CC) -c $(CFLAGS) -o $@ $<

build/powder-sse3-opengl: $(patsubst build/obj/%.o,build/obj/%.powder-sse3-opengl.o,$(OBJS))
	$(CC) $(CFLAGS) $(LDFLAGS) $(EXTRA_OBJS) $(patsubst build/obj/%.o,build/obj/%.powder-sse3-opengl.o,$(OBJS)) $(LIBS) -o $@
	strip $@
build/obj/%.powder-sse3-opengl.o: src/%.c $(HEADERS)
	$(CC) -c $(CFLAGS) -o $@ $<


build/powder-64-sse3: $(patsubst build/obj/%.o,build/obj/%.powder-64-sse3.o,$(OBJS))
	$(CC) $(CFLAGS) $(LDFLAGS) $(EXTRA_OBJS) $(patsubst build/obj/%.o,build/obj/%.powder-64-sse3.o,$(OBJS)) $(LIBS) -o $@
	strip $@
build/obj/%.powder-64-sse3.o: src/%.c $(HEADERS)
	$(CC) -c $(CFLAGS) -o $@ $<

build/powder-64-sse2: $(patsubst build/obj/%.o,build/obj/%.powder-64-sse2.o,$(OBJS))
	$(CC) $(CFLAGS) $(LDFLAGS) $(EXTRA_OBJS) $(patsubst build/obj/%.o,build/obj/%.powder-64-sse2.o,$(OBJS)) $(LIBS) -o $@
	strip $@
build/obj/%.powder-64-sse2.o: src/%.c $(HEADERS)
	$(CC) -c $(CFLAGS) -o $@ $<

build/powder-debug-64: $(patsubst build/obj/%.o,build/obj/%.powder-debug-64.o,$(OBJS))
	$(CC) $(CFLAGS) $(LDFLAGS) $(EXTRA_OBJS) $(patsubst build/obj/%.o,build/obj/%.powder-debug-64.o,$(OBJS)) $(LIBS) -o $@
	strip $@
build/obj/%.powder-debug-64.o: src/%.c $(HEADERS)
	$(CC) -c $(CFLAGS) -o $@ $<

build/powder-64-sse3-opengl: $(patsubst build/obj/%.o,build/obj/%.powder-64-sse3-opengl.o,$(OBJS))
	$(CC) $(CFLAGS) $(LDFLAGS) $(EXTRA_OBJS) $(patsubst build/obj/%.o,build/obj/%.powder-64-sse3-opengl.o,$(OBJS)) $(LIBS) -o $@
	strip $@
build/obj/%.powder-64-sse3-opengl.o: src/%.c $(HEADERS)
	$(CC) -c $(CFLAGS) -o $@ $<

build/powder-sse3.exe: $(patsubst build/obj/%.o,build/obj/%.powder-sse3.exe.o,$(OBJS))
	$(CC) $(CFLAGS) $(LDFLAGS) $(EXTRA_OBJS) $(patsubst build/obj/%.o,build/obj/%.powder-sse3.exe.o,$(OBJS)) $(LIBS) -o $@
	strip $@
	chmod 0644 $@
build/obj/%.powder-sse3.exe.o: src/%.c $(HEADERS)
	$(CC) -c $(CFLAGS) -o $@ $<

build/powder-sse2.exe: $(patsubst build/obj/%.o,build/obj/%.powder-sse2.exe.o,$(OBJS))
	$(CC) $(CFLAGS) $(LDFLAGS) $(EXTRA_OBJS) $(patsubst build/obj/%.o,build/obj/%.powder-sse2.exe.o,$(OBJS)) $(LIBS) -o $@
	strip $@
	chmod 0644 $@
build/obj/%.powder-sse2.exe.o: src/%.c $(HEADERS)
	$(CC) -c $(CFLAGS) -o $@ $<

build/powder-sse.exe: $(patsubst build/obj/%.o,build/obj/%.powder-sse.exe.o,$(OBJS))
	$(CC) $(CFLAGS) $(LDFLAGS) $(EXTRA_OBJS) $(patsubst build/obj/%.o,build/obj/%.powder-sse.exe.o,$(OBJS)) $(LIBS) -o $@
	strip $@
	chmod 0644 $@
build/obj/%.powder-sse.exe.o: src/%.c $(HEADERS)
	$(CC) -c $(CFLAGS) -o $@ $<

build/powder-64-sse2.exe: $(patsubst build/obj/%.o,build/obj/%.powder-64-sse2.exe.o,$(OBJS))
	$(CC) $(CFLAGS) $(LDFLAGS) $(EXTRA_OBJS) $(patsubst build/obj/%.o,build/obj/%.powder-64-sse2.exe.o,$(OBJS)) $(LIBS) -o $@
	$(WIN64_STRIP) $@
	chmod 0644 $@
build/obj/%.powder-64-sse2.exe.o: src/%.c $(HEADERS)
	$(CC) -c $(CFLAGS) -o $@ $<

build/powder-64-sse3.exe: $(patsubst build/obj/%.o,build/obj/%.powder-64-sse3.exe.o,$(OBJS))
	$(CC) $(CFLAGS) $(LDFLAGS) $(EXTRA_OBJS) $(patsubst build/obj/%.o,build/obj/%.powder-64-sse3.exe.o,$(OBJS)) $(LIBS) -o $@
	$(WIN64_STRIP) $@
	chmod 0644 $@
build/obj/%.powder-64-sse3.exe.o: src/%.c $(HEADERS)
	$(CC) -c $(CFLAGS) -o $@ $<


.PHONY: clean

clean:
	rm -f build/obj/*.o
	rm -f build/obj/elements/*.o



powder-icc: $(SOURCES)
	/opt/intel/Compiler/11.1/073/bin/intel64/icc -m64 -o$@ -Iincludes/ -O2 -march=core2 -msse3 -mfpmath=sse -lSDL -lbz2 -lm -xW $(SOURCES) -std=c99 -D_POSIX_C_SOURCE=200112L

build/obj/powder-res.o: src/Resources/powder-res.rc src/Resources/powder.ico src/Resources/document.ico
	cd src/Resources && $(WIN_RES) powder-res.rc powder-res.o
	mv src/Resources/powder-res.o build/obj/powder-res.o

build/obj/powder-res-64.o: src/Resources/powder-res.rc src/Resources/powder.ico src/Resources/document.ico
	cd src/Resources && $(WIN64_RES) powder-res.rc ../../build/obj/powder-res-64.o

powder-x: $(SOURCES)
	gcc -o $@ $(CFLAGS) $(OFLAGS) $(LFLAGS_X) $(MFLAGS) $(SOURCES) -DMACOSX -DPIX32BGRA -arch x86_64 -framework Cocoa -framework SDL
	strip $@ 
	mv $@ build
powder-x-ogl: $(SOURCES)
	gcc -o $@ $(CFLAGS) $(OFLAGS) $(LFLAGS_X) $(MFLAGS) $(SOURCES) -DOpenGL -DMACOSX -DPIX32BGRA -arch x86_64 -framework Cocoa -framework SDL -framework OpenGL
	strip $@ 
	mv $@ build

MACOS_ARM64_SDL_PREFIX ?= $(shell brew --prefix sdl12-compat 2>/dev/null)
MACOS_ARM64_CFLAGS := -std=c99 -fcommon -D_POSIX_C_SOURCE=200112L -D_GNU_SOURCE -DPIX32OGL -DPIXALPHA -DMACOSX -Iincludes -I$(MACOS_ARM64_SDL_PREFIX)/include
MACOS_ARM64_OFLAGS := -O3 -ffast-math -ftree-vectorize -funsafe-math-optimizations
MACOS_ARM64_LDFLAGS := -L$(MACOS_ARM64_SDL_PREFIX)/lib
MACOS_ARM64_APP := build/PowderSim.app
MACOS_ARM64_APP_CONTENTS := $(MACOS_ARM64_APP)/Contents
MACOS_ARM64_APP_EXECUTABLE := $(MACOS_ARM64_APP_CONTENTS)/MacOS/powder-macos-arm64

.PHONY: powder-macos-arm64 powder-macos-app
powder-macos-arm64: build/powder-macos-arm64

build/powder-macos-arm64: $(SOURCES) Makefile
	mkdir -p $(@D)
	$(CC) $(MACOS_ARM64_CFLAGS) $(MACOS_ARM64_OFLAGS) -arch arm64 $(SOURCES) -o $@ $(MACOS_ARM64_LDFLAGS) -lSDLmain -lSDL -lbz2 -lm -pthread -framework Cocoa

powder-macos-app: powder-macos-arm64
	rm -rf "$(MACOS_ARM64_APP)"
	mkdir -p "$(MACOS_ARM64_APP_CONTENTS)/MacOS" "$(MACOS_ARM64_APP_CONTENTS)/Resources"
	cp -f build/powder-macos-arm64 "$(MACOS_ARM64_APP_EXECUTABLE)"
	cp -f src/Resources/Info-macos-arm64.plist "$(MACOS_ARM64_APP_CONTENTS)/Info.plist"
	cp -f src/Resources/powder.icns "$(MACOS_ARM64_APP_CONTENTS)/Resources/powder.icns"
	