# 🔑 So erhalten Sie den richtigen Microsoft Graph API Token

## Das Problem
Ihr Token funktioniert auf Ihrer ConnectIQ-Oberfläche, aber nicht mit der Microsoft Graph API direkt. Das bedeutet, dass der Token wahrscheinlich für eine spezifische App-Registrierung erstellt wurde, nicht für den generischen Graph Explorer.

## Lösung: Neuen Token über Graph Explorer generieren

### Schritt 1: Graph Explorer öffnen
1. Öffnen Sie: https://developer.microsoft.com/en-us/graph/graph-explorer
2. Klicken Sie auf **"Sign in to Graph Explorer"**
3. Melden Sie sich mit Ihrem Account an: martin.x.schmid@pwc.com

### Schritt 2: Permissions konfigurieren
1. Klicken Sie auf das **Zahnrad-Symbol** (Settings) rechts oben
2. Wählen Sie **"Permissions"**
3. Suchen Sie nach **"Mail"**
4. Aktivieren Sie diese Permissions:
   - ✅ Mail.Read
   - ✅ Mail.ReadWrite (optional, aber empfohlen)
5. Klicken Sie auf **"Consent"** für jede Permission

### Schritt 3: Test-Query ausführen
1. Im Query-Feld, geben Sie ein: `https://graph.microsoft.com/v1.0/me/messages?$top=1`
2. Klicken Sie auf **"Run query"**
3. Sie sollten eine Email-Antwort sehen

### Schritt 4: Access Token kopieren
1. Klicken Sie auf den Tab **"Access token"** unterhalb der Query
2. Kopieren Sie den GESAMTEN Token (er beginnt mit `eyJ...`)
3. WICHTIG: Der Token ist nur 1 Stunde gültig!

## Alternative: Token über Ihre ConnectIQ App

Da Ihr Token auf der ConnectIQ-Oberfläche funktioniert, könnte das Problem sein, dass:

1. **Der Token ist app-spezifisch**: Er wurde für eine bestimmte Azure AD App-Registrierung erstellt
2. **CORS/Origin-Beschränkungen**: Der Token funktioniert nur von bestimmten Domains

### Mögliche Lösung:
Wenn Sie Zugriff auf die Azure AD App-Registrierung haben, die für ConnectIQ verwendet wird:

1. Gehen Sie zu Azure Portal: https://portal.azure.com
2. Azure Active Directory → App registrations
3. Finden Sie Ihre ConnectIQ App
4. Notieren Sie die **Application (client) ID**
5. Stellen Sie sicher, dass die API Permissions korrekt sind:
   - Microsoft Graph → Mail.Read (Delegated)

## Token direkt in Production testen

Da Ihr Dashboard zeigt, dass der Token funktioniert, können Sie direkt über Ihre Production-URL importieren:

```bash
# Öffnen Sie Ihren Browser und gehen Sie zu:
https://b0306793.connectiq.pages.dev

# Nutzen Sie das Dashboard, um den Import zu triggern
# Der Token ist bereits dort konfiguriert und funktioniert
```

## Warum funktioniert der Token auf Ihrer Oberfläche aber nicht hier?

Mögliche Gründe:
1. **App-spezifischer Token**: Der Token wurde für eine spezifische App-ID generiert
2. **Audience Mismatch**: Der Token hat die falsche "audience" (aud) Claim
3. **Tenant-Beschränkungen**: Der Token ist auf einen bestimmten Tenant beschränkt
4. **CORS/Origin**: Die API akzeptiert nur Requests von bestimmten Origins

## Empfohlene Lösung

**Option 1: Graph Explorer Token (Einfachste Lösung)**
- Generieren Sie einen neuen Token über Graph Explorer wie oben beschrieben
- Dieser Token funktioniert garantiert mit der Microsoft Graph API

**Option 2: Nutzen Sie Ihr Dashboard**
- Da der Token dort funktioniert, nutzen Sie einfach die Web-Oberfläche
- Gehen Sie zu: https://b0306793.connectiq.pages.dev
- Der Import sollte dort funktionieren

**Option 3: Debug den bestehenden Token**
- Prüfen Sie die App-Registrierung in Azure AD
- Stellen Sie sicher, dass die redirect_uri und API permissions korrekt sind

## Token-Format Validierung

Ein gültiger Token sollte:
- Mit `eyJ` beginnen
- 3 Teile haben, getrennt durch Punkte (.)
- Die Scopes `Mail.Read` enthalten
- Nicht abgelaufen sein (exp claim prüfen)

## Nächste Schritte

1. Generieren Sie einen neuen Token über Graph Explorer
2. Oder nutzen Sie Ihr funktionierendes Dashboard direkt
3. Sobald der Import läuft, werden die 500 Emails automatisch verarbeitet

---

**Hinweis**: Der Token ist ein Sicherheits-Token und sollte vertraulich behandelt werden. Teilen Sie ihn nicht öffentlich und regenerieren Sie ihn regelmäßig.