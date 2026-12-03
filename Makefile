compile:
	./scripts/CompileScripts.sh $(DAY) $(IN_FILE)

setup:
	./scripts/SetupDay.sh $(DAY)

main:
	./scripts/SetupMain.sh