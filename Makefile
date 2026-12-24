# Dizzy Balloon (Pony Inc., 1985) - desensamblado
#
# Una cinta con seis ficheros: la presentacion de Philips (DB, en BASIC, y TOTAL, sus sprites), el programa del juego (DB, en BASIC) y tres
# binarios llamados X que se cargan uno encima de otro: los textos y los sonidos, los dibujos, y el codigo maquina.
#
# El orden: sacar los ficheros de la cinta -> trazar y generar los listados -> reensamblarlos, volver a montar la cinta y
# comprobar que sale byte a byte -> las comprobaciones que el reensamblado NO cubre.
# La cinta no se distribuye: hace falta dizzyballoon.cas en la raiz, y `make comprueba` verifica su sha256.

JUEGO  = dizzyballoon
CAS    = dizzyballoon.cas
SHA    = 79dec4585f93df3515fea3287bd6445a3d005f6418322cf05790d2a06eb9234d
SRC    = src
WORK   = work
W      = $(WORK)
ORG    = 0xD7A0
TAM    = 0x1860
CINTA  = $(W)/cinta
MONTA  = $(W)/monta
export JUEGO TAM W ORG
# los tres binarios que no se quedan: nombre, direccion y tamanio
OTROS  = total:0xD000:0x301 pantallas:0xE5B0:0xA50 dibujos:0xD800:0x1800
TITULO = Dizzy Balloon (Pony Inc., 1985) para MSX, en cinta

all: listado verify sanity

$(CAS):
	@echo "=================================================================="
	@echo " Falta $@, y este repositorio NO lo distribuye."
	@echo " Es la cinta Dizzy Balloon (Pony Inc., 1985) para MSX, 25806 bytes"
	@echo " en formato .cas."
	@echo "     sha256: $(SHA)"
	@echo "=================================================================="
	@false

comprueba: $(CAS)
	@echo "$(SHA)  $(CAS)" | shasum -a 256 -c -

$(CINTA)/$(JUEGO).bin: $(CAS) tools/monta_cinta.py tools/formatos.py tools/cinta.py
	@python3 tools/monta_cinta.py extrae $(CINTA)

# El trazado sigue el flujo desde los puntos de entrada: las rutinas que el BASIC llama con USR y el arranque de los que se cargan con R.
$(W)/$(JUEGO).trace.json: $(CINTA)/$(JUEGO).bin $(wildcard $(SRC)/*.entries) $(wildcard $(SRC)/*.nocode)
	python3 tools/z80trace.py $(CINTA)/$(JUEGO).bin $(ORG) $(SRC)/$(JUEGO).entries $(W)/$(JUEGO) $(SRC)/$(JUEGO).nocode
	@set -e; for o in $(OTROS); do n=$${o%%:*}; r=$${o#*:}; \
	python3 tools/z80trace.py $(CINTA)/$$n.bin $${r%%:*} $(SRC)/$$n.entries $(W)/$$n $(SRC)/$$n.nocode; done

trace: $(W)/$(JUEGO).trace.json

listado: comprueba $(W)/$(JUEGO).trace.json $(wildcard $(SRC)/*.notes)
	python3 tools/mkasm.py $(CINTA)/$(JUEGO).bin $(ORG) $(W)/$(JUEGO).trace.json \
	        $(SRC)/$(JUEGO).notes $(WORK)/msx.sym $(SRC)/$(JUEGO).asm "$(TITULO): el codigo maquina del juego"
	@set -e; for o in $(OTROS); do n=$${o%%:*}; r=$${o#*:}; \
	python3 tools/mkasm.py $(CINTA)/$$n.bin $${r%%:*} $(W)/$$n.trace.json $(SRC)/$$n.notes $(WORK)/msx.sym $(SRC)/$$n.asm "$(TITULO): $$n"; done
	python3 tools/programa.py genera

# La prueba que decide si el desensamblado es fiable: los seis listados dan sus bytes, y con ellos sale la cinta entera.
verify: comprueba $(CINTA)/$(JUEGO).bin
	@mkdir -p $(MONTA)
	@set -e; for o in cargador:0x8001: total:0xD000: programa:0: pantallas:0xE5B0: dibujos:0xD800: $(JUEGO):0xD7A0:; do n=$${o%%:*}; r=$${o#*:}; \
	sh tools/verify_build.sh $(SRC)/$$n.asm $(CINTA)/$$n.bin $${r%%:*} sin $(MONTA); done
	@echo "== la cinta, montada con lo reensamblado =="
	@python3 tools/monta_cinta.py monta $(MONTA)

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo, o lineas sin explicar.
sanity: $(W)/$(JUEGO).trace.json
	@echo "=================================================================="
	@echo " ningun byte declarado como datos puede salir como codigo, ni una entrada caer en datos"
	@echo "=================================================================="
	@python3 tools/check_trace.py $(W)/$(JUEGO).trace.json $(SRC)/$(JUEGO).nocode
	@python3 tools/check_datos_como_codigo.py $(W) $(SRC)
	@python3 tools/check_entradas.py $(SRC)/$(JUEGO).entries $(SRC)/$(JUEGO).notes $(SRC)/$(JUEGO).nocode
	@python3 tools/check_notas.py $(SRC)/$(JUEGO).notes $(SRC)/$(JUEGO).asm
	@echo "=================================================================="
	@echo " ni un byte de los cuatro binarios sin asignar"
	@echo "=================================================================="
	@python3 tools/presupuesto.py $(W) $(SRC)
	@set -e; for o in $(OTROS); do n=$${o%%:*}; r=$${o#*:}; echo "-- $$n"; \
	python3 tools/check_notas.py $(SRC)/$$n.notes $(SRC)/$$n.asm; \
	JUEGO=$$n ORG=$${r%%:*} TAM=$${r#*:} python3 tools/check_datos_como_codigo.py $(W) $(SRC); \
	JUEGO=$$n ORG=$${r%%:*} TAM=$${r#*:} python3 tools/presupuesto.py $(W) $(SRC); done
	@echo "=================================================================="
	@echo " ni una linea de los dos programas en BASIC sin explicar, ni un byte de la cinta"
	@echo "=================================================================="
	@python3 tools/programa.py comprueba
	@python3 tools/textos.py comprueba

densidad:
	@python3 tools/densidad.py $(SRC)/$(JUEGO).asm

test:
	@python3 -m unittest tests.test_listado -v
	@$(PYIMG) -m unittest tests.test_juego -v

.PHONY: all comprueba trace listado verify sanity densidad test

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar la cinta. Necesitan PIL, numpy y lameenc (el python de Programs), gcc y una BIOS japonesa de MSX1.
# ---------------------------------------------------------------------------
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
SALIDA ?= $(W)/web
imagenes:
	$(PYIMG) tools/imagenes.py $(SALIDA)

gif:
	$(PYIMG) tools/escenas.py $(SALIDA)

sonidos:
	$(PYIMG) tools/sonidos.py $(SALIDA)

.PHONY: imagenes gif sonidos

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
