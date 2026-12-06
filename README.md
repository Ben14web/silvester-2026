# Silvester 2026 – Würzburg

Website für die Silvesterparty am 31.12.2026 ab 19:00 Uhr.

## Dateien
- `index.html`: Website
- `supabase/schema.sql`: Datenbankschema für Anmeldungen, private Nachrichten und Musikwünsche

## Nächster Einrichtungsschritt: Supabase
1. Supabase in ChatGPT verbinden.
2. Ein neues Supabase-Projekt anlegen (Region Frankfurt/EU, falls angeboten).
3. Im Projekt den **SQL Editor** öffnen.
4. Den kompletten Inhalt von `supabase/schema.sql` einfügen und ausführen.
5. Unter **Project Settings → API** die **Project URL** und den **anon / publishable key** bereithalten. Diese beiden Werte werden für die Website benötigt.

**Wichtig:** Niemals den `service_role`-Key in die Website oder ins öffentliche GitHub-Repository eintragen. Der ist geheim. Die Datenbank nutzt Row Level Security (RLS). Namen, Zusagen und Begleitpersonen sind öffentlich lesbar, private Nachrichten dagegen nicht.

## Aktueller Stand
Die Website ist eine erste Vorschau. Die Formulare speichern noch nichts. Nach Einrichtung des Supabase-Projekts verbinden wir die Formulare und die öffentliche Gästeliste mit der Datenbank. Danach richten wir das Hosting ein.
