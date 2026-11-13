.PHONY: all sim clean
all:            ## Regenera PCB, Gerber, STL e imágenes
	bash scripts/build_all.sh
sim:            ## Simulación del filtro
	python3 scripts/sim_diplexer.py
clean:          ## Removes only untracked build output; versioned deliverables stay
	git clean -fd -- fabrication enclosure/stl enclosure/gen
