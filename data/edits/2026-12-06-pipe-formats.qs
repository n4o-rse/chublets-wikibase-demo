# S2b of the plan in PRIMER.md (LinkedPipes): readable (P145) and writable (P154) file formats of the tools in the Alligator pipe, from the pipe
# https://w3id.org/linkedpipes/pipe/alligator (counts and dates, CSV -> alligator-ca -> Alligator file -> Alligator -> Allen relations -> AMT -> chronology).
# Format items from data/edits/2026-12-06-file-formats.qs: Q936 comma-separated values, Q937 Turtle, Q938 HTML, Q939 Cypher Query Language, Q940 Alligator file.
# Every statement has the pipe page as reference (S6).
# Alligator (Q359): reads the Alligator file, writes the Allen relations as Turtle, Cypher and CSV.
Q359	P145	Q940	S6	"https://w3id.org/linkedpipes/pipe/alligator"
Q359	P154	Q937	S6	"https://w3id.org/linkedpipes/pipe/alligator"
Q359	P154	Q939	S6	"https://w3id.org/linkedpipes/pipe/alligator"
Q359	P154	Q936	S6	"https://w3id.org/linkedpipes/pipe/alligator"
# Academic Meta Tool (Q358): writes the chronology as Turtle, Cypher and HTML.
# What AMT reads is not settled yet (the pipe names Turtle, Cypher and CSV for the Allen relations): add P145 here once Florian has said which.
Q358	P154	Q937	S6	"https://w3id.org/linkedpipes/pipe/alligator"
Q358	P154	Q939	S6	"https://w3id.org/linkedpipes/pipe/alligator"
Q358	P154	Q938	S6	"https://w3id.org/linkedpipes/pipe/alligator"
# alligator-ca: new chublet (no Wikidata item, no open-archaeo entry); reads counts and dates as CSV, writes the Alligator file.
CREATE
LAST	Len	"alligator-ca"
LAST	Den	"chublet: R workflow for the correspondence analysis that feeds Alligator (counts and dates to an Alligator file)"
LAST	P2	Q106
LAST	P118	Q108
LAST	P122	Q109
LAST	P125	"https://github.com/leiza-rse/alligator-ca"	P126	Q114	P248	Q363
LAST	P123	Q111
LAST	P145	Q936	S6	"https://w3id.org/linkedpipes/pipe/alligator"
LAST	P154	Q940	S6	"https://w3id.org/linkedpipes/pipe/alligator"
