TEMPL:=_sources/template.html

PD=pandoc.exe --standalone \
--metadata title="cancrizans canon" \
--template $(TEMPL) \
--from markdown --to html5 --css style.css

index.html: $(TEMPL) _sources/index.md
	$(PD) _sources/index.md -o index.html

clean:
	rm index.html || true