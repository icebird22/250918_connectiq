# Test-Queries für CustomGPT

Diese Queries kannst du nach der Einrichtung zum Testen verwenden:

## Basis-Tests

1. **Health Check:**
   ```
   Ist die API erreichbar? Zeige mir den Health-Status.
   ```

2. **Einfache Statistik:**
   ```
   Zeige mir die Email-Statistiken der letzten 30 Tage.
   ```

3. **Suche nach Absender:**
   ```
   Zeige mir alle Emails von Microsoft.
   ```

## Erweiterte Suchen

4. **Zeitbasierte Suche:**
   ```
   Welche Emails habe ich heute bekommen?
   ```

5. **Kombinierte Suche:**
   ```
   Finde alle Emails mit "Meeting" im Betreff aus der letzten Woche.
   ```

6. **Anhang-Suche:**
   ```
   Zeige mir alle Emails mit Anhängen aus diesem Monat.
   ```

## Aggregationen

7. **Top-Absender:**
   ```
   Wer sind meine Top 10 Email-Absender?
   ```

8. **Domain-Analyse:**
   ```
   Von welchen Firmen-Domains bekomme ich die meisten Emails?
   ```

9. **Zeitverlauf:**
   ```
   Zeige mir mein Email-Volumen der letzten 14 Tage als Diagramm.
   ```

## Spezifische Analysen

10. **Projekt-Suche:**
    ```
    Suche alle Emails zum Thema "Cloudflare" oder "ConnectIQ".
    ```

11. **Kunden-Kommunikation:**
    ```
    Analysiere meine Email-Kommunikation mit @microsoft.com Adressen.
    ```

12. **Ungelesene Emails:**
    ```
    Wie viele ungelesene Emails habe ich und von wem sind die wichtigsten?
    ```

## Komplexe Analysen (mit Code Interpreter)

13. **Visualisierung:**
    ```
    Erstelle ein Balkendiagramm meiner Email-Aktivität pro Wochentag.
    ```

14. **Trend-Analyse:**
    ```
    Analysiere den Trend meiner Email-Kommunikation über die letzten 30 Tage.
    ```

15. **Netzwerk-Analyse:**
    ```
    Mit wem kommuniziere ich am häufigsten? Erstelle eine Top 20 Liste.
    ```

## Debug-Queries (bei Problemen)

16. **Verbindungstest:**
    ```
    Kannst du auf die Email-API zugreifen? Führe einen Health-Check durch.
    ```

17. **Datenbank-Status:**
    ```
    Wie viele Emails sind insgesamt in der Datenbank?
    ```

18. **Letzte Emails:**
    ```
    Zeige mir die 5 neuesten Emails.
    ```

## Erwartete Antworten

- Bei erfolgreicher Verbindung sollte der GPT Daten zurückgeben
- Bei Fehlern sollte eine klare Fehlermeldung erscheinen
- Der GPT sollte proaktiv weitere Analysen vorschlagen
- Visualisierungen sollten automatisch erstellt werden, wenn sinnvoll