# ConnectIQ - E-Mail Search System

## 🎯 Projekt-Philosophie
**Schwerpunkt:** Einfache Lösung ohne unnötige Komplexität
- **Einfache Integration** (Cloudflare Pages, Hono)
- **Einfache UI** (Minimalistisch, funktional)
- **Ausgeklügeltes Datenbankschema** (Kern der Applikation mit FTS5)

## 📊 Aktueller Status
- **Production:** https://master.connectiq.pages.dev (0 E-Mails, fresh deployment)
- **Dev:** https://dev.connectiq.pages.dev (0 E-Mails, fresh deployment)
- **Projekt-Pfad:** `/home/user/connectiq/`
- **CustomGPT Config:** `/home/user/connectiq/public/customgpt-config-production.yaml`

## 🛠 Tech Stack
- **Runtime:** Cloudflare Pages/Workers (Edge)
- **Backend:** Hono Framework (Lightweight)
- **Database:** D1 SQLite mit FTS5 Full-Text Search
- **Language:** TypeScript
- **Deployment:** Wrangler CLI

## 📋 KI-Agent Regeln
**Vollständige Details in:** `/home/user/connectiq/KI-AGENT-RULES.md`

1. **Pausieren bei größeren Fehlern oder Unklarheiten** - PAUSE mit präziser Rückfrage
2. **Automatisiere, statt nur zu erklären** - Direkte Ausführung bevorzugen
3. **Wenn API-Key oder Credentials fehlen** - Immer Rückfrage stellen
4. **Präzise Antworten & Outputs** - Machine-friendly Format
5. **Explizite Fehlerlogs und Reproduzierbarkeit** - LOG mit allen Details
6. **Sicherheits- und Berechtigungschecks** - SECURITY_WARN vor riskanten Aktionen
7. **Fallback-Strategien & Timeouts** - Retry-Policy und Timeouts definieren
8. **Kommunikation bei Annahmen** - ASSUMPTION markieren
9. **Bevorzugtes Antwort-Vokabular** - Kurze, klare Tokens verwenden
10. **Wenn mehrere Lösungswege existieren** - Max. 3 Optionen präsentieren
11. **Nur echte, autorisierte Daten verwenden** ⚠️ - Keine Testdaten ohne Erlaubnis
12. **DOCUMENT_AND_POSTMORTEM** - Jeden Schritt dokumentieren
13. **Immer FRESH_DEPLOY_SIMPLE** ⚠️ - Bei Schema-Änderungen DB neu aufbauen

## 🔌 GPT Endpoints (5 implementiert)
1. **GET /api/stats** - E-Mail-Statistiken
2. **POST /api/emails/search** - Strukturierte Suche mit Filtern
3. **POST /api/emails/query** - Natural Language Suche
4. **GET /api/emails/{id}** - Einzelne E-Mail abrufen
5. **GET /api/emails/aggregate/by-sender** - Sender-Statistiken

## ✅ Gelöste Probleme
- **FTS5 T.email_id Fehler:** Gelöst durch Neuerstellen der FTS-Tabelle ohne content-Option
- **POST Search:** Funktioniert einwandfrei mit korrekter FTS-Implementation
- **Deployment:** Stabile Branch-Deployments (master für Prod, dev für Test)
- **CORS:** Konfiguriert für CustomGPT Integration

## 🗂 Projekt-Struktur
```
/home/user/connectiq/
├── src/
│   ├── index.tsx              # Hauptanwendung
│   ├── api-endpoints.ts       # API Route Handlers
│   └── services/
│       ├── search-engine.ts   # FTS-Suche
│       └── email-processor.ts # E-Mail-Verarbeitung
├── migrations/
│   ├── 0001_initial_schema.sql
│   └── 0002_add_fts_search.sql
├── public/
│   └── customgpt-config-production.yaml
├── wrangler.jsonc            # Cloudflare Konfiguration
├── ecosystem.config.cjs      # PM2 für lokale Entwicklung
└── KI-AGENT-RULES.md         # 13 Regeln für KI-Assistenten
```

## 🔑 Wichtige Befehle
```bash
# Lokal entwickeln
cd /home/user/connectiq && npm run build && pm2 start ecosystem.config.cjs

# Deployment
npx wrangler pages deploy dist --project-name connectiq               # Prod
npx wrangler pages deploy dist --project-name connectiq --branch dev  # Dev

# Datenbank
npx wrangler d1 execute connectiq-production --remote --command="..."  # Prod
npx wrangler d1 execute connectiq-production --local --command="..."   # Lokal
```

## ⚠️ Bekannte Einschränkungen
- Cloudflare Workers: Kein Node.js fs, keine langen Prozesse
- D1 Database: SQLite-basiert, gut für <10GB Daten
- Edge Runtime: 10ms CPU Zeit Limit (Free), 30ms (Paid)

## 📝 Deployment nach Änderungen
Nach jedem Deployment IMMER bereitstellen:
- **Production App:** https://master.connectiq.pages.dev
- **Dev App:** https://dev.connectiq.pages.dev
- **CustomGPT Config:** `/home/user/connectiq/public/customgpt-config-production.yaml`