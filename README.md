# Silvester 2026 – Würzburg

Website für die Silvesterparty am 31.12.2026 ab 19:00 Uhr.

## Dateien
- `index.html`: Website inklusive Countdown, Anmeldung, öffentlicher Gästeliste und Musikwünschen
- `supabase/schema.sql`: SQL-Schema für Anmeldungen, private Nachrichten und Musikwünsche

## Supabase-Projekt
Das Projekt `silvester-2026` ist in der EU-Region Frankfurt angelegt und die Datenbank ist eingerichtet.

- Projekt-URL: `https://bpwllbrapacjwwdozzbt.supabase.co`
- Die Website verwendet den öffentlichen Publishable-Key. Das ist für eine öffentliche Website vorgesehen, solange RLS aktiv ist.
- Niemals den `service_role`-Key oder einen Secret-Key in die Website oder ins öffentliche GitHub-Repository eintragen.

## Datenschutz und Zugriff
- Namen, Zu-/Absagen und Begleitpersonen sind für alle Besucher mit dem Website-Link sichtbar – wie für die Gästeliste gewünscht.
- Private Nachrichten werden getrennt gespeichert und sind nicht öffentlich lesbar.
- Musikwünsche können eingereicht und von allen Gästen angesehen werden.
- Alle drei Tabellen haben Row Level Security (RLS) aktiviert.

## Aktueller Stand
Die Formulare sind mit Supabase verbunden. Das Hosting ist noch nicht eingerichtet; bis dahin ist die Website über GitHub als Quellcode erreichbar, aber noch nicht als normale Party-Website veröffentlicht.
