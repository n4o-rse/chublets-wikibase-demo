# S2a of the plan in PRIMER.md (LinkedPipes): file formats of the Alligator pipe as items, so that readable (P145) and writable (P154) file format can point at them.
# Wikidata twins checked by Florian with lookup_formats.py and lookup_formats2.py on 2026-12-06: CSV Q935809, Turtle Q114409, HTML Q8811.
# Cypher has no file format item on Wikidata; its twin is the query language Q16834355. The Alligator file (.agt) has no twin.
# Expected ids (dry run on 2026-12-06): Q936 comma-separated values, Q937 Turtle, Q938 HTML, Q939 Cypher Query Language, Q940 Alligator file.
# All five are instances of Q3 (Instance): apply-qs creates items only, so a class "file format" cannot be made here; it needs the importer route (PRIMER.md, part D).
# The media type stays in the description: P212 has the domain software (Q100), so it cannot stand on a format item (PRIMER.md, part D).
CREATE
LAST	Len	"comma-separated values"
LAST	Den	"file format used to store data (media type text/csv)"
LAST	P2	Q3
LAST	P4	"Q935809"
CREATE
LAST	Len	"Turtle"
LAST	Den	"format for expressing data in the RDF data model (media type text/turtle)"
LAST	P2	Q3
LAST	P4	"Q114409"
CREATE
LAST	Len	"HTML"
LAST	Den	"family of markup languages for displaying content in a web browser (media type text/html)"
LAST	P2	Q3
LAST	P4	"Q8811"
CREATE
LAST	Len	"Cypher Query Language"
LAST	Den	"declarative graph query language for the Neo4j graph database; here also the name of script files in it"
LAST	P2	Q3
LAST	P4	"Q16834355"
CREATE
LAST	Len	"Alligator file"
LAST	Den	"input file of Alligator (.agt) that alligator-ca writes from counts and dates"
LAST	P2	Q3
