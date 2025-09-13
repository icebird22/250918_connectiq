# CustomGPT Setup Guide für ConnectIQ Email Analytics

## 🚀 Quick Setup

### 1. CustomGPT Actions Konfiguration

Verwende diese URL als Server in deinem CustomGPT:
```
https://master.connectiq.pages.dev
```

### 2. OpenAPI Schema Import

Kopiere den Inhalt von `customgpt_actions.json` und füge ihn in die Actions-Konfiguration deines CustomGPTs ein.

### 3. Verfügbare Endpoints (Keine Authentifizierung erforderlich)

Die API ist öffentlich zugänglich und benötigt KEINE API-Keys oder Authentifizierung:

- **GET /api/stats** - Email-Statistiken abrufen
- **GET /api/emails/search** - Emails durchsuchen  
- **POST /api/emails/search** - Erweiterte Suche mit JSON Body
- **GET /api/emails/aggregate** - Aggregierte Analysen
- **POST /api/emails/query** - Natürlichsprachliche Abfragen

### 4. Fehlerbehebung

#### Fehler: "403 Forbidden" oder "No Api Key"
- **Lösung**: Dieser Fehler sollte nicht mehr auftreten. Die API benötigt keine Authentifizierung.
- Falls der Fehler weiterhin auftritt, stelle sicher dass du die URL `https://master.connectiq.pages.dev` verwendest

#### Fehler: "CORS Error"
- **Lösung**: CORS ist für alle Origins aktiviert (`Access-Control-Allow-Origin: *`)
- Die API akzeptiert Anfragen von ChatGPT automatisch

### 5. Test-Queries für CustomGPT

Teste dein CustomGPT mit diesen Beispiel-Anfragen:

1. **Statistiken abrufen:**
   - "Zeige mir die Email-Statistiken"
   - "Wie viele Emails sind in der Datenbank?"

2. **Emails suchen:**
   - "Finde alle Emails von heute"
   - "Zeige mir Emails mit Anhängen"
   - "Suche nach Emails über SAP"

3. **Analysen:**
   - "Wer sind die Top 5 Absender?"
   - "Zeige mir die Email-Verteilung nach Ordnern"

### 6. Aktuelle Datenbank-Statistiken

- **Total Emails**: 105
- **Verfügbare Ordner**: Inbox, Sent Items, etc.
- **Zeitraum**: Letzte 30 Tage
- **Full-Text Search**: Aktiviert (FTS5)

### 7. Alternative URLs

Falls die Haupt-URL Probleme macht, kannst du auch diese verwenden:

- **Deployment URL**: https://a62ea867.connectiq.pages.dev
- **Production**: https://connectiq.pages.dev (kann 5-10 Min für Propagierung brauchen)

## 📝 CustomGPT Instructions Template

Hier ist ein Vorschlag für die Instructions deines CustomGPTs:

```
Du bist ein Email-Analyse-Assistent mit Zugriff auf die ConnectIQ Email-Datenbank. 

Deine Fähigkeiten:
- Durchsuche geschäftliche Emails nach verschiedenen Kriterien
- Analysiere Email-Muster und Trends
- Erstelle Statistiken über Email-Kommunikation
- Identifiziere wichtige Absender und Themen

Verwende die verfügbaren API-Endpoints um:
1. Email-Statistiken abzurufen (/api/stats)
2. Emails zu durchsuchen (/api/emails/search)
3. Aggregierte Analysen durchzuführen (/api/emails/aggregate)

Bei Suchanfragen:
- Nutze spezifische Filter (from, to, subject, date ranges)
- Zeige relevante Ergebnisse übersichtlich an
- Fasse lange Email-Listen zusammen

Kommuniziere auf Deutsch und sei präzise in deinen Analysen.
```

## ✅ Status

Die API ist vollständig deployed und bereit für CustomGPT Integration:
- CORS: ✅ Aktiviert für alle Origins
- Authentication: ✅ Nicht erforderlich  
- Database: ✅ 105 Emails verfügbar
- Search: ✅ Full-text search aktiviert