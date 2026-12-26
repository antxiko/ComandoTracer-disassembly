# Comando Tracer (Zeus Software / Dinamic, MSX, cinta) - desensamblado
#
# Una cinta con un cargador en BASIC y cinco BIN: la pantalla de carga; letras, dibujos, musica y efectos; los sprites; el tercio de arriba de
# la pantalla de juego; y el programa. Cada listado va en las direcciones donde acaba cada cosa; tools/monta_cinta.py dice que trozo de la
# cinta es cada uno.
#
# El orden: sacar los ficheros -> trazar, juntar las notas y generar los listados -> reensamblar, volver a montar la cinta y comprobar que
# sale byte a byte -> lo que el reensamblado NO cubre.
# La cinta no se distribuye: hace falta en la raiz, tracer.tsx.

TSX  = tracer.tsx
SHA  = c1714b92d1c5c8034ff8a799469989478f7f4918b36ff40aed7131f3575c64ae
SRC  = src
W    = work
WORK = work
PY  ?= python3
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
MSX_BIOS ?= C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom
SALIDA ?= work/web
export MSX_BIOS W

MODS = portada traslado sprites datos marco juego
ORG_portada  = 0x9C40
ORG_traslado = 0xCE20
ORG_sprites  = 0x178E
ORG_datos    = 0x4000
ORG_marco    = 0x8A00
ORG_juego    = 0x9901
TAM_portada  = 0x1BBF
TAM_traslado = 0x181
TAM_sprites  = 0x27D0
TAM_datos    = 0x4000
TAM_marco    = 0x900
TAM_juego    = 0x4132
SYM = tools/msx.sym
TIT_portada  = COMANDO TRACER - MSX (Dinamic) - la pantalla de carga
TIT_traslado = COMANDO TRACER - MSX (Dinamic) - lleva dos ficheros debajo de la BIOS y del BASIC
TIT_sprites  = COMANDO TRACER - MSX (Dinamic) - los dibujos que se mueven
TIT_datos    = COMANDO TRACER - MSX (Dinamic) - fondos, letras, rotulos, musica y efectos
TIT_marco    = COMANDO TRACER - MSX (Dinamic) - el tercio de arriba de la pantalla
TIT_juego    = COMANDO TRACER - MSX (Dinamic) - el programa

.PHONY: all cinta trace listado verify sanity densidad test test_juego imagenes gif sonidos coteja

all: listado verify sanity

$(TSX):
	@echo " Falta $@, y este repositorio NO la distribuye. Es Comando Tracer (Zeus Software / Dinamic) para MSX, en cinta."
	@echo "     sha256: $(SHA)"
	@false

cinta: $(W)/.cinta
$(W)/.cinta: $(TSX) tools/tsx_parse.py tools/monta_cinta.py
	@echo "$(SHA)  $(TSX)" | shasum -a 256 -c -
	@$(PY) tools/tsx_parse.py $(TSX) $(W)/cinta --manifest >/dev/null
	@$(PY) tools/monta_cinta.py prepara
	@touch $@

$(W)/%.trace.json: $(W)/.cinta $(SRC)/%.entries $(SRC)/%.nocode tools/z80trace.py
	$(PY) tools/z80trace.py $(W)/$*.raw $(ORG_$*) $(SRC)/$*.entries $(W)/$* $(SRC)/$*.nocode

trace: $(MODS:%=$(W)/%.trace.json)

# Las notas de cada listado, de lo escrito a mano (src/*.mano y src/variables.txt).
$(W)/.notas: $(wildcard $(SRC)/*.mano) $(SRC)/variables.txt $(MODS:%=$(W)/%.trace.json) tools/anota.py
	$(PY) tools/anota.py
	@touch $@

$(SRC)/%.notes: $(W)/.notas ;

$(SRC)/%.asm: $(W)/%.trace.json $(SRC)/%.notes tools/mkasm.py
	$(PY) tools/mkasm.py $(W)/$*.raw $(ORG_$*) $(W)/$*.trace.json $(SRC)/$*.notes $(SYM) $@ "$(TIT_$*)"
.PRECIOUS: $(W)/%.trace.json

listado: $(MODS:%=$(SRC)/%.asm)

# La prueba que decide si el desensamblado es fiable: los listados dan los ficheros, y la cinta entera.
verify: listado
	@mkdir -p $(W)/monta
	@for m in $(MODS); do sh tools/verify_build.sh $(SRC)/$$m.asm $(W)/$$m.raw - sin $(W)/monta || exit 1; done
	@echo "== la cinta, montada con lo reensamblado =="
	@$(PY) tools/monta_cinta.py monta $(W)/monta

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo, o que un byte no este explicado.
sanity: listado
	@$(foreach m,$(MODS),echo "================ $(m)"; \
	  $(PY) tools/check_trace.py $(W)/$(m).trace.json $(SRC)/$(m).nocode && \
	  JUEGO=$(m) $(PY) tools/check_datos_como_codigo.py $(W) $(SRC) && \
	  $(PY) tools/check_entradas.py $(SRC)/$(m).entries $(SRC)/$(m).notes $(SRC)/$(m).nocode && \
	  $(PY) tools/check_notas.py $(SRC)/$(m).notes $(SRC)/$(m).asm && \
	  $(PY) tools/valida_c.py $(SRC)/$(m).asm $(SRC)/$(m).notes && \
	  JUEGO=$(m) ORG=$(ORG_$(m)) TAM=$(TAM_$(m)) $(PY) tools/presupuesto.py $(W) $(SRC) || exit 1;)

densidad:
	@for m in $(MODS); do echo "== $$m"; $(PY) tools/densidad.py $(SRC)/$$m.asm; done

test:
	@$(PY) -m unittest tests.test_listado -v

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar la cinta. Necesitan PIL, numpy y lameenc (PYIMG) y, menos las imagenes, la BIOS de un MSX1.
# ---------------------------------------------------------------------------
test_juego:
	$(PYIMG) -m unittest tests.test_juego -v

imagenes:
	$(PYIMG) tools/imagenes.py $(SALIDA)/imagenes

gif:
	$(PYIMG) tools/escenas.py $(SALIDA)/gif

sonidos:
	$(PYIMG) tools/sonidos.py $(SALIDA)/audio

coteja:
	$(PYIMG) tools/coteja.py

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
