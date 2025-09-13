# 🔑 Neuen Microsoft Graph Token holen

## Schritt-für-Schritt Anleitung

### 1. Öffne den Microsoft Graph Explorer
🔗 **URL**: https://developer.microsoft.com/en-us/graph/graph-explorer

### 2. Anmelden
- Klicke auf **"Sign in to Graph Explorer"** (oben rechts)
- Melde dich mit deinem Microsoft/Office 365 Account an
- **WICHTIG**: Verwende den Account, der Zugriff auf die gewünschten Emails hat

### 3. Berechtigungen bestätigen
Nach der Anmeldung musst du die Berechtigungen erteilen:
- **Mail.Read** (für Email-Zugriff) - ERFORDERLICH
- **Mail.ReadWrite** (optional, für erweiterte Funktionen)
- **User.Read** (für Benutzerinformationen)

Falls die Berechtigungen fehlen:
1. Klicke auf das **Zahnrad-Symbol** (Modify permissions)
2. Suche nach "Mail.Read"
3. Klicke auf "Consent" neben der Berechtigung
4. Bestätige im Popup-Fenster

### 4. Token abrufen
1. Klicke auf den **"Access token"** Tab (unter der URL-Leiste)
2. Der Token wird angezeigt (sehr lang, beginnt mit "eyJ...")
3. **KOPIERE DEN GESAMTEN TOKEN** (Klick auf Copy-Button)

### 5. Token in die Anwendung einsetzen

**Option A: Direkt in .dev.vars Datei:**
```bash
# Ersetze den alten Token in der .dev.vars Datei
MICROSOFT_TOKEN=HIER_DEN_NEUEN_TOKEN_EINFÜGEN
```

**Option B: Über Terminal-Befehl:**
```bash
# Ich kann das für dich machen, sobald du den Token hast
# Gib mir einfach den Token und ich update die Datei
```

### 6. Token testen
Nach dem Update teste ich automatisch, ob der Token funktioniert.

## ⚠️ Wichtige Hinweise

### Token-Gültigkeit
- Token sind **90 Minuten** gültig
- Für längere Sessions muss der Token erneuert werden
- Graph Explorer Tokens sind für Entwicklung/Test gedacht

### Sicherheit
- **NIEMALS** den Token öffentlich teilen
- Token nicht in Git committen
- Token regelmäßig erneuern

### Fehlersuche
**"Invalid signature" Fehler:**
- Token ist abgelaufen → Neuen Token holen
- Token wurde nicht vollständig kopiert → Nochmal kopieren

**"Insufficient privileges" Fehler:**
- Mail.Read Berechtigung fehlt → In Graph Explorer erteilen

## 🎯 Nächste Schritte

1. Hole den neuen Token wie oben beschrieben
2. Gib mir den Token (ich update die .dev.vars)
3. Ich importiere dann die echten Emails
4. CustomGPT kann mit echten Daten arbeiten

**Brauchst du Hilfe bei einem der Schritte?**