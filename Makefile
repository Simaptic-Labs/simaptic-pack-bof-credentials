# Build BOF credential modules from upstream source.
# Requires: x86_64-w64-mingw32-gcc, i686-w64-mingw32-gcc (MinGW-w64)
#
# handlekatz is x64-only and its upstream builds PIC shellcode, not a standard
# BOF. The .o Empire uses is a separate BOF port kept checked in; it is NOT
# rebuilt by this Makefile. When a proper BOF build is upstreamed, add it here.
#
# static_syscalls_dump is x64-only upstream.

CC_x64 := x86_64-w64-mingw32-gcc
CC_x86 := i686-w64-mingw32-gcc
STRIP_x64 := x86_64-w64-mingw32-strip
STRIP_x86 := i686-w64-mingw32-strip
OUTDIR := pack/module_source

.PHONY: all clean nanodump tgtdelegation bofroast credman static_syscalls_dump

all: nanodump tgtdelegation bofroast credman static_syscalls_dump

nanodump:
	@echo "Building nanodump"
	@mkdir -p $(OUTDIR)/bof/nanodump
	$(CC_x64) -c src/nanodump/source/entry.c -o $(OUTDIR)/bof/nanodump/nanodump.x64.o \
		-masm=intel -Wall -I src/nanodump/include -Wl,--dynamicbase -Os -DNANO -DBOF
	$(STRIP_x64) --strip-unneeded $(OUTDIR)/bof/nanodump/nanodump.x64.o
	$(CC_x86) -c src/nanodump/source/entry.c -o $(OUTDIR)/bof/nanodump/nanodump.x86.o \
		-masm=intel -Wall -I src/nanodump/include -Wl,--dynamicbase -Os -DNANO -DBOF
	$(STRIP_x86) --strip-unneeded $(OUTDIR)/bof/nanodump/nanodump.x86.o

tgtdelegation:
	@echo "Building tgtdelegation"
	@mkdir -p $(OUTDIR)/bof/tgtdelegation
	$(CC_x64) -c src/tgtdelegation/tgtdelegation.c -o $(OUTDIR)/bof/tgtdelegation/tgtdelegation.x64.o -Os -s -w
	$(STRIP_x64) -N tgtdelegation.c $(OUTDIR)/bof/tgtdelegation/tgtdelegation.x64.o
	$(CC_x86) -c src/tgtdelegation/tgtdelegation.c -o $(OUTDIR)/bof/tgtdelegation/tgtdelegation.x86.o -Os -s -w
	$(STRIP_x86) -N tgtdelegation.c $(OUTDIR)/bof/tgtdelegation/tgtdelegation.x86.o

bofroast:
	@echo "Building bofroast"
	@mkdir -p $(OUTDIR)/bof/bofroast
	$(CC_x64) -c src/bofroast/kerberoast.c -o $(OUTDIR)/bof/bofroast/kerberoast.x64.o -Os
	$(CC_x86) -c src/bofroast/kerberoast.c -o $(OUTDIR)/bof/bofroast/kerberoast.x86.o -Os

credman:
	@echo "Building credman"
	@mkdir -p $(OUTDIR)/bof/credman
	$(CC_x64) -c src/credman/CredMan.c -o $(OUTDIR)/bof/credman/credman.x64.o -Os
	$(CC_x86) -c src/credman/CredMan.c -o $(OUTDIR)/bof/credman/credman.x86.o -Os

static_syscalls_dump:
	@echo "Building static_syscalls_dump"
	@mkdir -p $(OUTDIR)/bof/credentials/static_syscalls_dump
	$(CC_x64) -c src/static_syscalls_dump/entry.c -o $(OUTDIR)/bof/credentials/static_syscalls_dump/syscallsdump.x64.o \
		-I src/static_syscalls_dump -masm=intel

clean:
	rm -f $(OUTDIR)/bof/nanodump/nanodump.x64.o $(OUTDIR)/bof/nanodump/nanodump.x86.o
	rm -f $(OUTDIR)/bof/tgtdelegation/tgtdelegation.x64.o $(OUTDIR)/bof/tgtdelegation/tgtdelegation.x86.o
	rm -f $(OUTDIR)/bof/bofroast/kerberoast.x64.o $(OUTDIR)/bof/bofroast/kerberoast.x86.o
	rm -f $(OUTDIR)/bof/credman/credman.x64.o $(OUTDIR)/bof/credman/credman.x86.o
	rm -f $(OUTDIR)/bof/credentials/static_syscalls_dump/syscallsdump.x64.o
