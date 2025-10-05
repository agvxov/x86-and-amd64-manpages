.ONESHELL:

main:
	./main.sh

tar: main
	cd data
	tar -I 'gzip --best' -cf "../x86_and_amd64_instruction_reference_manpages_($$(date +"%Y-%m-%d-%s")).tar.gz" *.x86

clean:
	-rm data/*.md
	-rm data/*.x86
