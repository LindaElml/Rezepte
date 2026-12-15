# Meine Rezepte – Einrichtung

Dauer: ca. 20 Minuten, am besten am Computer. Beide Dienste sind kostenlos.

## 1. Datenbank anlegen (Supabase)

1. Auf https://supabase.com ein Konto erstellen (am einfachsten „Continue with GitHub“, nach Schritt 2 – oder per E-Mail).
2. **New project** → Name z. B. `rezepte`, Region **Frankfurt (eu-central-1)**, ein Datenbank-Passwort vergeben (gut aufbewahren, wird aber für die App nicht gebraucht).
3. Links **SQL Editor** → **New query** → den kompletten Inhalt von `setup.sql` einfügen → **Run**. Es sollte „Success“ erscheinen.
4. **Authentication → Sign In / Providers**: **„Allow new users to sign up“ ausschalten** und speichern. So kann sich niemand Fremdes ein Konto anlegen.
5. **Authentication → Users → Add user → Create new user**: deine E-Mail + Passwort, Haken bei **„Auto Confirm User“**. Dasselbe für deinen Partner.
6. **Project Settings → API** (bzw. „Data API“ / „API Keys“): Kopiere
   - die **Project URL** (`https://xxxx.supabase.co`)
   - den **anon public key** (bei neuen Projekten heißt er „publishable key“, beginnt mit `sb_publishable_…`).
   Den **service_role / secret key** NIEMALS verwenden.
7. Beide Werte in `config.js` eintragen (Texteditor reicht).

## 2. App hosten (GitHub Pages)

1. Auf https://github.com ein Konto anlegen.
2. **New repository** → Name `rezepte` → **Public** → Create.
3. **„uploading an existing file“** → alle Dateien aus dem Ordner hineinziehen (`index.html`, `config.js`, `manifest.json`, `sw.js`, `icon-*.png`; `setup.sql`, die Anleitung und die Importdatei sind optional) → **Commit changes**.
4. **Settings → Pages** → Source: **Deploy from a branch**, Branch **main**, Ordner **/ (root)** → Save.
5. Nach 1–2 Minuten läuft die App unter `https://DEIN-NAME.github.io/rezepte/`.

Öffentlich sichtbar ist nur der App-Code. Die Rezepte liegen geschützt in Supabase und sind nur mit Login erreichbar. Der „anon/publishable key“ ist dafür gedacht, öffentlich zu sein.

## 3. Aufs Handy

- **iPhone:** Link in **Safari** öffnen → anmelden → Teilen-Symbol → **„Zum Home-Bildschirm“**.
- **Android:** Link in **Chrome** öffnen → anmelden → Menü ⋮ → **„App installieren“** bzw. **„Zum Startbildschirm hinzufügen“**.

## 4. Rezepte importieren

In der App: **☰ → Datei importieren** → `rezepte-import.json` wählen → **Jetzt importieren**.
Neue Rezepte von Claude bekommst du als `.json`-Datei: speichern („In Dateien sichern“) und genauso importieren. Alternativ den JSON-Text kopieren und ins Textfeld einfügen.

## Gut zu wissen

- **Pausierung:** Kostenlose Supabase-Projekte werden nach ca. 7 Tagen ohne Nutzung pausiert. Die Daten bleiben erhalten; im Supabase-Dashboard auf **„Restore project“** klicken. Wer die App regelmäßig öffnet, merkt davon nichts.
- **Offline:** Zuletzt geladene Rezepte und die Liste sind auch ohne Netz lesbar. Ändern geht nur online.
- **Gemeinsam:** Alle angelegten Nutzer sehen dieselben Rezepte und dieselbe Einkaufsliste. Beim Öffnen der App wird automatisch aktualisiert.
- **Sicherung:** ☰ → **Alle Rezepte exportieren** erzeugt eine `.json`-Datei mit allem.
- **Update der App:** geänderte Dateien einfach erneut in GitHub hochladen.

## Rezept-Dateiformat (für Claude)

```json
{"format":"meine-rezepte","version":1,"recipes":[{
  "id":"rkurzname",            // gleiche id = Rezept wird aktualisiert
  "title":"…", "servings":4, "time":"30 Min.",
  "tags":["vegetarisch","schnelles abendessen"],
  "source":"https://… oder Buch, S. 42",
  "ingredients":[{"a":200,"u":"g","n":"Mehl"},{"a":[2,3],"u":"","n":"Zwiebeln"},{"a":null,"u":"","n":"Salz"}],
  "steps":["[200 g] Mehl unterrühren …"],   // [Menge] wird beim Skalieren umgerechnet
  "note":"…"}]}
```
Zutaten dürfen auch als Text kommen („200 g Mehl“), die App zerlegt sie dann selbst.

## Automatisch wach halten (gegen die Pausierung)

Die Datei `.github/workflows/keepalive.yml` fragt alle 3 Tage kurz die Datenbank an – damit wird das Projekt nie pausiert.

1. Im GitHub-Repo: **Add file → Create new file**, als Namen genau `.github/workflows/keepalive.yml` eingeben, Inhalt der Datei einfügen, **Commit**.
2. **Settings → Secrets and variables → Actions → New repository secret**, zweimal:
   - `SUPABASE_URL` = deine Project URL
   - `SUPABASE_ANON_KEY` = dein anon/publishable key
3. **Actions** → „Supabase wach halten“ → **Run workflow** zum Testen. Grüner Haken = alles gut.

Falls etwas schiefgeht (z. B. Projekt doch pausiert), schickt GitHub dir automatisch eine E-Mail über den fehlgeschlagenen Lauf.
