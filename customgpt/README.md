# ConnectIQ Email Analytics - CustomGPT Package

## 📦 Inhalt dieses Pakets

Dieses Verzeichnis enthält alle notwendigen Dateien zur Einrichtung eines CustomGPT für die ConnectIQ Email Analytics Platform.

### Dateien:

1. **`customgpt_instructions.md`** - Die kompletten Instruktionen für den GPT
   - Name und Beschreibung
   - Detaillierte Anweisungen für das Verhalten
   - Conversation Starters
   - Capabilities-Einstellungen

2. **`customgpt_actions.json`** - OpenAPI 3.1 Schema für die API-Integration
   - Alle API-Endpoints
   - Parameter-Definitionen
   - Response-Schemas
   - **WICHTIG**: Server-URL muss angepasst werden!

3. **`SETUP_GUIDE.md`** - Schritt-für-Schritt Anleitung
   - Detaillierte Setup-Instruktionen
   - Fehlerbehebung
   - Verwendungsbeispiele

4. **`test_queries.md`** - Testabfragen
   - 18+ vorgefertigte Test-Queries
   - Von einfach bis komplex
   - Hilft beim Testen der Integration

## 🚀 Schnellstart

1. **Server-URL anpassen** in `customgpt_actions.json`:
   ```json
   "servers": [
     {
       "url": "https://3000-ivpjum6wdgbmwuuml4xwq-6532622b.e2b.dev",
       "description": "ConnectIQ Email Analytics Server"
     }
   ]
   ```

2. **CustomGPT erstellen** auf https://chat.openai.com/gpts/create

3. **Konfiguration einfügen**:
   - Instructions aus `customgpt_instructions.md`
   - Actions aus `customgpt_actions.json`

4. **Testen** mit Queries aus `test_queries.md`

## 🔑 Wichtige Informationen

### Server-URL
Die aktuelle Server-URL für deine Sandbox ist:
```
https://3000-ivpjum6wdgbmwuuml4xwq-6532622b.e2b.dev
```

Diese URL ist gültig solange die Sandbox läuft (max. 1 Stunde nach letzter Aktivität).

### API-Endpoints

Hauptendpoints die der GPT nutzt:
- `/api/emails/search` - Volltextsuche
- `/api/emails/stats` - Statistiken
- `/api/emails/{id}` - Einzelne Email
- `/api/emails/aggregate/by-sender` - Gruppierung nach Absender
- `/api/emails/aggregate/by-date` - Zeitverlauf
- `/api/emails/aggregate/by-domain` - Domain-Analyse
- `/api/health` - Health Check

### Datenbank-Status
- **Emails geladen**: ✅ Ja
- **Datenbank**: Cloudflare D1 (lokal)
- **Server**: PM2 Process "connectiq"

## 📝 Anpassungen

Falls du Änderungen vornehmen möchtest:

1. **API erweitern**: Bearbeite `src/index.tsx` und update `customgpt_actions.json`
2. **GPT-Verhalten ändern**: Bearbeite `customgpt_instructions.md`
3. **Neue Features**: Erweitere die API und das OpenAPI-Schema entsprechend

## 🔧 Server-Management

```bash
# Status prüfen
pm2 status

# Logs anzeigen
pm2 logs connectiq --nostream

# Server neustarten
pm2 restart connectiq

# Neue URL abrufen (falls Sandbox neu gestartet)
# GetServiceUrl mit Port 3000
```

## ⚠️ Sicherheitshinweise

1. **Datenschutz**: Der GPT hat Zugriff auf alle Email-Daten in der Datenbank
2. **Sharing**: Teile den GPT-Link nur mit vertrauenswürdigen Personen
3. **API-Sicherheit**: Die API hat keine Authentifizierung (da privater Server)
4. **Sandbox-Limits**: Server läuft max. 1 Stunde nach letzter Aktivität

## ✅ Fertig zur Verwendung!

Alle Dateien sind vorbereitet. Folge der `SETUP_GUIDE.md` für die Einrichtung deines CustomGPT.