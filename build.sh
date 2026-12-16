pandoc.exe --standalone \
--metadata title="cancrizans canon" \
--template _sources/template.html \
--from markdown --to html5 --css style.css README.md -o index.html 