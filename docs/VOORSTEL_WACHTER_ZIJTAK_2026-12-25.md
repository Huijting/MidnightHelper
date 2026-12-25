# Voorstel: de PTR-wachter altijd naar main, en de regisseur kijkt ook op de zijtakken

Bouwchat 25-12. **Status 25 dec: deel B en deel C zijn TOEGEPAST.** Rob typte zelf in de bouwchat: *"pas het wachter-voorstel"*.
Deel B lukt niet vanuit een chat: de routine is niet door een chat gemaakt, dus alleen Rob kan hem wijzigen (de weigering is GEMETEN).
Rob plakte de hele nieuwe opdracht zelf (*"geplakt"*); teruggelezen en goed. Daarin zijn ook de oude regels over een PTR van 12.1.5 en BlizzCon van
september vervangen (hij volgt nu 12.2). Of het werkt, blijkt bij de eerste run: 26 dec, 05:40.

## Oorzaak

- **GEMETEN** (run van 25 dec, sessie `cse_01AezjgmHAjxbbgfETm9Wc3j`): de cloud zet elke run op een eigen tak
  (`claude/keen-thompson-n9kwgc`). De wachter pushte daarheen, met als uitleg: *"de sessie-regels staan alleen een push naar branch
  claude/keen-thompson-n9kwgc toe"*. De opdracht zegt wél `git push origin main`. De twee spreken elkaar tegen en hij koos de sessie-regel.
- Hij meldde het zelf, in een telefoonmelding en in zijn slotbericht. Die melding kwam niet in `REGIE.md` terecht.
- **AFGELEID**: zo ging het ook op 18 en 30 nov en 8, 13, 17 en 20 dec (zelfde soort taknaam; die runs zijn niet gelezen). Op de andere
  dagen koos hij de opdracht. Daarom gaat het maar soms mis.
- NIET GEMETEN: of de routine een instelling heeft die pushen naar main vrijgeeft.

## B. PTR-wachter, `trig_018jpghYW8vRpDsj9qkWWD8f`

Alleen dit stuk verandert; de rest van de opdracht blijft gelijk.

**Oud** (letterlijk, uit de opdracht van 16 nov):

```
Then commit and push to main, in this order:
  git pull --rebase origin main
  git add docs/PTR_12.1_WATCH.md
  git commit
  git push origin main

ALWAYS pull --rebase first: another watch pushes to this same branch each morning and a human works in this repo daily. If the push is rejected, pull --rebase again and retry once.
```

**Nieuw**:

```
Then commit and push to main, in this order:
  git add docs/PTR_12.1_WATCH.md
  git commit
  git pull --rebase origin main
  git push origin HEAD:main

THE BRANCH: the cloud starts you on a branch of its own (claude/...), and the session's general rules may name that branch as the place to push. For this task the owner of this repo, Rob, has decided otherwise: your entry goes to main, and only your entry. Use `git push origin HEAD:main`; it works from any local branch. Never force-push. If the push is rejected because main moved, pull --rebase again and retry once.

CHECK IT, every run, as the last step:
  git fetch origin main
  git show origin/main:docs/PTR_12.1_WATCH.md | grep -c "^- \[YYYY-MM-DD\]"     (today's date)
The count must be 1 or more. Is it 0, or was the push refused? Then do not work around it: push to your own branch, and start your closing message and your notification with "NOT ON MAIN", the branch name and the exact refusal.
```

De volgorde is ook anders: eerst committen, dan `pull --rebase`. In de oude volgorde weigert git de rebase zolang de regel nog niet
gecommit is (GEMETEN in de run van 25 dec: hij moest eerst `git stash` doen).

## C. Regisseur, `docs/REGIE.md` hoofdstuk 6, stap 2

De routine en het recept `/regisseur` volgen allebei hoofdstuk 6 (GEMETEN: dat staat er zelf). Eén wijziging daar dekt dus beide,
zolang hun eigen opdracht dit niet tegenspreekt (de routine-tekst is nog niet gelezen).

**Oud**:

```
2. De zes wachter-bestanden: heeft elk een regel van vandaag (de ideeënbus: van afgelopen zondag)? Geen regel =
   "niet gedraaid", nooit "niets gevonden". Staat er een `[MOET GEFIKST]`, `[RAAKT ONS]` of "nakijken", dan is dat nieuws.
```

**Nieuw**:

```
2. De zes wachter-bestanden: heeft elk een regel van vandaag (de ideeënbus: van afgelopen zondag)? Geen regel op `main`?
   Kijk eerst op de zijtakken: `git fetch origin`, dan `git for-each-ref --sort=-committerdate --no-merged origin/main
   refs/remotes/origin/claude` en van elke tak van vandaag `git log -1 --stat`. Staat de regel daar, meld dan "gedraaid,
   staat alleen op tak X (commit Y)". Pas als hij daar ook niet staat: "niet gedraaid". Nooit "niets gevonden".
   Staat er een `[MOET GEFIKST]`, `[RAAKT ONS]` of "nakijken", dan is dat nieuws.
```

De rij "PTR/roadmap-wachter draaide 25 dec niet" in tabel 5 en de zin in blok 0 kloppen niet: hij draaide wel, zijn regel stond op
de zijtak (367368f, sinds 25 dec op main). `REGIE.md` heeft één schrijver, de regisseur; die haalt ze weg.
