// Copyright (c) 2026 Emanuele Ciotola. All Rights Reserved.
// PROJECT: GlutiEnd — See LICENSE file in root for terms.

const String ppDe = r'''
## Datenschutzerklärung von GlutiEnd

**Version:** 2.0
**Datum des Inkrafttretens:** 23. Dezember 2026
**Letzte Aktualisierung:** 23. Dezember 2026

---

Diese Datenschutzerklärung beschreibt die Modalitäten der Verarbeitung personenbezogener Daten, die über die mobile und webbasierte Anwendung **GlutiEnd** erfolgt, entwickelt in Übereinstimmung mit der **Verordnung (EU) 2016/679 (DSGVO)**, dem **italienischen Datenschutzkodex (Gesetzesdekret Nr. 196/2003 in der durch das Gesetzesdekret Nr. 101/2018 geänderten Fassung)** sowie den anwendbaren Leitlinien und Verfügungen der italienischen Datenschutzbehörde (*Garante per la protezione dei dati personali*) und des Europäischen Datenschutzausschusses (EDSA/EDPB).

---

# Zweck der Anwendung

GlutiEnd ist eine Anwendung, die es Nutzern ermöglicht, Informationen zu Lebensmitteln durch das Scannen von Barcodes abzurufen, unter besonderer Berücksichtigung der Bedürfnisse von Menschen mit Zöliakie oder Laktoseintoleranz.

Die Anwendung ermöglicht es Nutzern außerdem, spezifische Ernährungspräferenzen festzulegen, Hinweise auf Grundlage voreingestellter Informationsfilter zu erhalten, lokale Kataloge für die Offline-Nutzung herunterzuladen, durch das Teilen von Produktmeldungen an der internen Community teilzunehmen und — für authentifizierte Nutzer — zur öffentlichen kollaborativen Datenbank **Open Food Facts** ([https://world.openfoodfacts.org](https://world.openfoodfacts.org)) beizutragen.

**Datenquellen und Lizenzen von Open Food Facts**

GlutiEnd ruft Lebensmitteldaten ab und ermöglicht Nutzerbeiträge für das Projekt **Open Food Facts**, einen gemeinnützigen französischen Verein (*Loi 1901*), der seine Inhalte unter drei verschiedenen offenen Lizenzen zur Verfügung stellt:

* **Open Database License (ODbL 1.0)** für die Datenbank als Ganzes (einschließlich Namensnennungs- und Share-Alike-Pflichten);
* **Database Contents License (DbCL 1.0)** für einzelne textliche und strukturierte Inhalte der Datenbank;
* **Creative Commons Attribution-ShareAlike 3.0 (CC BY-SA 3.0)** für von Beitragenden hochgeladene Produktfotos.

**Wichtiger Hinweis – Haftungsbeschränkung**

Die von GlutiEnd bereitgestellten Informationen dienen ausschließlich Informations- und Unterstützungszwecken für den Nutzer.

Die Anwendung **ist kein Medizinprodukt**, **erteilt keine medizinische Beratung**, **hat keinen diagnostischen oder therapeutischen Wert** und **entfaltet keine rechtlich verbindlichen Wirkungen oder Bewertungen**.

Die angezeigten Informationen ersetzen in keiner Weise:

* den Rat eines Arztes oder einer anderen qualifizierten medizinischen Fachkraft;
* das Lesen der offiziellen Produktetiketten der Lebensmittel;
* die direkt vom Hersteller bereitgestellten Informationen.

Die von der Anwendung erzeugten Bewertungen beruhen ausschließlich auf den in der Datenbank verfügbaren Daten (aus Open Food Facts und Community-Meldungen) sowie auf den vom Nutzer konfigurierten Einstellungen und spiegeln möglicherweise keine Änderungen der Produktzusammensetzung, Rezepturanpassungen durch Hersteller, Fehler bei kollaborativen Eingaben oder fehlende Informationen wider.

Der Nutzer ist stets verpflichtet, Zusammensetzung und Kennzeichnung der Produkte vor dem Verzehr eigenständig zu überprüfen.

---

# 1. Verantwortlicher

Verantwortlicher für die Verarbeitung personenbezogener Daten ist:

**Emanuele Ciotola**

E-Mail:
**supporto-glutiend@googlegroups.com**

Für alle Anfragen im Zusammenhang mit der Verarbeitung personenbezogener Daten oder zur Ausübung der Rechte nach der DSGVO und dem italienischen Datenschutzkodex können Sie sich an die oben genannte Adresse wenden.

---

# 2. Arten der verarbeiteten Daten

Die Anwendung verarbeitet ausschließlich diejenigen Daten, die für ihren Betrieb, die technische Sicherheit und die Bereitstellung der angebotenen Funktionen im Einklang mit dem Grundsatz der Datenminimierung (Art. 5 Abs. 1 lit. c DSGVO) erforderlich sind.

## 2.1 Anonyme Nutzer

Wenn GlutiEnd ohne Anmeldung genutzt wird, verbleiben die personenbezogenen Daten des Nutzers und die konfigurierten Präferenzen ausschließlich auf dem Gerät und werden lokal über **SharedPreferences** (bzw. *LocalStorage* im Web) gespeichert.

Hierzu gehören:

* Scan-Verlauf;
* Anwendungseinstellungen und Präferenz für den Offline-Katalog;
* Präferenzen hinsichtlich der vom Nutzer ausgewählten Ernährungs- und Gesundheitsfunktionen.

Diese personenbezogenen Daten **werden nicht an die Server des Verantwortlichen übermittelt**.

Anonyme Nutzer **können keine** neuen Produkte einreichen oder Fotos über die Anwendung auf Open Food Facts hochladen; sie können ausschließlich Produkte abfragen, lokale/Offline-Funktionen nutzen sowie interne textbasierte Community-Meldungen einsehen, absenden oder darüber abstimmen (verknüpft ausschließlich mit der technischen `uid` der anonymen Sitzung in Cloud Firestore und vorbehaltlich technischer Anti-Spam-Schutzmaßnahmen).

In der Community veröffentlichte Meldungen dürfen ausschließlich enthalten:

* Informationen über das gemeldete Lebensmittel oder Produkt;
* etwaige vom Nutzer eingegebene Anmerkungen;
* den Grund der Meldung.

Die Identität des meldenden Nutzers, einschließlich **Vorname, Nachname, E-Mail-Adresse oder sonstiger Identifikationsdaten**, **wird unter keinen Umständen veröffentlicht oder sichtbar mit der Meldung verknüpft**.

Meldungen anderer Nutzer können unabhängig von einer Authentifizierung von allen Nutzern der Anwendung eingesehen werden.

---

## 2.2 Authentifizierte Nutzer

Der Nutzer kann sich über **Firebase Authentication** mit einem Konto bei folgenden Anbietern authentifizieren:

* Google;
* Facebook.

Nach der Authentifizierung werden vom Anbieter die zur Identifizierung des Nutzers erforderlichen Daten abgerufen, die umfassen können:

* Vorname;
* Nachname;
* E-Mail-Adresse;
* Telefonnummer, sofern verfügbar oder mit dem zur Authentifizierung verwendeten Profil verknüpft.

Diesen Informationen wird eine eindeutige Nutzerkennung (**User ID / `uid`**) zugeordnet.

GlutiEnd greift nicht auf die Authentifizierungszugangsdaten des Nutzers (wie Passwörter oder gleichwertige Instrumente) zu und verarbeitet solche Informationen nicht.

Nur authentifizierte Nutzer können die Cloud-Synchronisierung zwischen mehreren Geräten, die Kontoverwaltung sowie die Funktion zum Einreichen neuer Produkte und Fotos bei Open Food Facts nutzen.

---

## 2.3 In der Cloud-Datenbank gespeicherte Daten

Für authentifizierte Nutzer werden in **Cloud Firestore** folgende Daten in Verknüpfung mit der Nutzerkennung (`uid`) gespeichert:

* Scan-Verlauf;
* Liste der übermittelten Meldungen;
* abgegebene Stimmen zu Community-Meldungen sowie minimale technische Metadaten, die für Sicherheitsregeln und Anti-Spam-Maßnahmen erforderlich sind;
* Einstellungen zu Ernährungspräferenzen:
  * Zusatzstoffwarnung;
  * Strenger Kreuzkontaminationsfilter;
  * Laktoseintoleranz;
  * etwaige Einstellungen zu Kontaminationshinweisen;
* Präferenz bezüglich des ausgewählten Offline-Datenbank-*Tiers* (sofern mit dem Konto synchronisiert);
* ausgewählte Sprache;
* gewähltes visuelles Theme;
* technische Nachweise über die Annahme der jeweils aktuellen Fassung der rechtlichen Dokumente (Nutzungsbedingungen und Datenschutzerklärung).

Die durch die Authentifizierung erlangten Identifikationsdaten (Vorname, Nachname, E-Mail-Adresse sowie ggf. verfügbare Telefonnummer) werden ausschließlich verwendet, um:

* die Kontoverwaltung zu ermöglichen;
* die Daten des Nutzers korrekt seinem Profil zuzuordnen;
* Identität und Berechtigungen des Nutzers beim Zugriff auf Cloud-Dienste und Produktbeiträge zu prüfen;
* die authentifizierten Nutzern vorbehaltenen Funktionen bereitzustellen.

---

## 2.4 Cookies und lokale Speichertechnologien

GlutiEnd (sowohl als Web-App als auch als mobile App) verwendet keine Profiling-Cookies, keine Werbe-Tracking-Tools und keine vom Verantwortlichen betriebenen Analyse-Systeme Dritter.

Die Anwendung nutzt ausschließlich technisch zwingend erforderliche lokale Speichertechnologien (wie *SharedPreferences* auf Mobilgeräten und *LocalStorage / technische Cookies* im Browser) allein zu dem Zweck:

* die Nutzersitzung über Firebase Authentication sicher aktiv zu halten;
* Nutzereinstellungen (z. B. Sprache, visuelles Theme, Offline-Tier) sowie die Bestätigung der Annahme der aktuellen Fassung der rechtlichen Dokumente lokal zu speichern.

Da es sich ausschließlich um technische Hilfsmittel handelt, die für die Erbringung des vom Nutzer angeforderten Dienstes unerlässlich sind, ist gemäß der ePrivacy-Richtlinie, Art. 122 des italienischen Gesetzesdekrets Nr. 196/2003 und den Leitlinien der italienischen Datenschutzbehörde keine vorherige Einwilligung des Nutzers erforderlich. Der Nutzer wird über deren Einsatz durch diese Datenschutzerklärung informiert, ohne dass Cookie-Banner oder gesonderte Dokumente erforderlich sind.

Lokal gespeicherte Daten verbleiben auf dem Gerät des Nutzers, bis sie gelöscht werden oder die Anwendung deinstalliert wird.

---

## 2.5 Lokale Datenbank für die Offline-Nutzung

GlutiEnd ermöglicht es dem Nutzer, eine lokale Kopie von Lebensmitteldaten auf sein Gerät herunterzuladen, um das Nachschlagen und Scannen von Produkten auch ohne aktive Internetverbindung zu ermöglichen.

Die Offline-Datenbankpakete (**`gluten_free`**, **`euro_core`**, **`america_core`**, **`global_top`**) werden aus öffentlichen **Open Food Facts**-*Dumps* erzeugt (die unter der Lizenz **ODbL 1.0** stehen) und über **GitHub Releases** heruntergeladen (in der Web-Version aus technischen Routing- und CORS-Sicherheitsgründen über den **Cloudflare Workers**-Proxy).

Die Offline-Datenbank:

* enthält ausschließlich Informationen zu Lebensmitteln und **keine personenbezogenen Daten des Nutzers**;
* kann getrennt in den Anwendungseinstellungen aktualisiert oder gelöscht werden (während das bloße Leeren des Caches im Verlauf gespeicherte Produkte beibehält);
* stellt eine statische Kopie zum Zeitpunkt ihrer Veröffentlichung dar und spiegelt daher möglicherweise spätere Online-Änderungen oder Aktualisierungen nicht wider;
* verknüpft offline abgefragte Produkte nicht automatisch mit dem persönlichen Nutzerprofil und nutzt sie nicht zur Erstellung von Verhaltensprofilen.

Bei Wiederherstellung der Internetverbindung (und unter Beachtung der Netzwerkeinstellungen des Nutzers) kann die Anwendung eine **automatische Hintergrundüberprüfung und -synchronisierung** von Informationen zu offline gescannten Produkten durchführen, einschließlich der Verwaltung von Entfernungs- oder Veralterungsmarkierungen (*„Tombstones“*) für nicht mehr vorhandene oder veraltete Produkte.

---

## 2.6 Verarbeitete Daten bei Produktbeiträgen über Cloudflare Workers und KV

Wenn sich ein authentifizierter Nutzer freiwillig dazu entschließt, über die entsprechende GlutiEnd-Funktion ein neues Produkt oder zugehörige Fotos an **Open Food Facts** zu übermitteln, gestaltet sich der Datenfluss wie folgt:

1. Das Gerät des Nutzers übermittelt das **Firebase ID Token**, die strukturierten Produktdaten und die ausgewählten komprimierten Fotos an den Edge-Proxy **Cloudflare Workers (`glutiend-off-proxy`)**;
2. Der Worker überprüft kryptografisch die Gültigkeit des Firebase ID Tokens über Firebase und liest die eindeutige Nutzerkennung (**`uid`**) aus;
3. **Pseudonymisierung gegenüber Open Food Facts:** Es werden keine Klartext-Identifikationsdaten (`Vorname`, `Nachname`, `E-Mail`, Telefonnummer oder Firebase-`uid`) an Open Food Facts übermittelt. Der Worker berechnet eine gesalzene kryptografische Kennung (**`app_uuid = SHA256(uid + salt)`**) und übermittelt den Beitrag mithilfe des dedizierten Anwendungskontos von GlutiEnd (**`OFF_USER_ID`**) an Open Food Facts;
4. **Technische Speicherung in Cloudflare KV:** Zur Gewährleistung der Dienstsicherheit und Missbrauchsprävention werden in **Cloudflare KV** folgende der `uid` des Nutzers zugeordnete technische Schlüssel gespeichert:
   * Schlüssel **`rl:<uid>:<Datum>`** zur Durchsetzung des täglichen Höchstlimits von **10 Einreichungen/Tag** pro Nutzer;
   * ggf. Schlüssel **`ban:<uid>`**, der ausschließlich dann gespeichert wird, wenn der Nutzer wegen Missbrauchs, Spams oder Verstoßes gegen die Nutzungsbedingungen von der Beitragsfunktion ausgeschlossen wird.

**Rechtliche Einordnung des gesalzenen Hashs (`SHA256(uid + salt)`)**

Die Kennung `app_uuid = SHA256(uid + salt)` stellt **aufseiten des Verantwortlichen ein pseudonymisiertes personenbezogenes Datum im Sinne von Art. 4 Nr. 5 DSGVO** dar — und **kein** absolut anonymes Datum —, da der Verantwortliche den verwendeten Schlüssel/*Salt* kennt und diese Kennung potenziell wieder der ursprünglichen `uid` und damit dem Profil des authentifizierten Nutzers zuordnen kann. Der gesalzene Hash wird als Maßnahme zur Datenminimierung und Sicherheit eingesetzt, um zu verhindern, dass reale Identifikationsdaten des Nutzers an Open Food Facts weitergegeben oder öffentlich zugänglich gemacht werden.

---

## 2.7 Unterscheidung zwischen lokaler Verarbeitung auf dem Gerät und Übermittlungen an Dritte

Um maximale Transparenz über Datenflüsse zu gewährleisten, wird streng zwischen Vorgängen ausschließlich auf dem Gerät und Übermittlungen an Drittinfrastrukturen oder Dritte unterschieden:

* **Ausschließlich lokale Verarbeitung (On-Device):**
  * Erfassung und Dekodierung von Barcodes über die Kamera;
  * perspektivisches Zuschneiden, Skalieren und JPEG-Komprimierung von Fotos vor einer etwaigen bestätigten Übermittlung;
  * optische Zeichenerkennung (**On-Device-OCR**) von Etikettentexten über `google_mlkit_text_recognition` auf Android und iOS (im Web deaktiviert) mit sofortiger Löschung der verarbeiteten temporären Datei und ohne Übermittlung des Bildes oder Textes an Cloud-OCR-Dienste;
  * lokale Speicherung über *SharedPreferences* / *LocalStorage* für anonyme Nutzer sowie Cache/technische Einstellungen;
  * Abfrage der bereits auf das Gerät heruntergeladenen Offline-SQLite-Datenbank;
  * Auslesen des System-Themes und anfängliche Erkennung der Gerätesprache.
* **Übermittlungen an Anbieter und Dritte:**
  * **Google Ireland Limited (Firebase Authentication und Cloud Firestore):** Kontoverwaltung, Sitzungsverwaltung und Cloud-Synchronisierung für authentifizierte Nutzer, interne Meldungen, Abstimmungen und Anti-Spam-Maßnahmen;
  * **Meta Platforms Ireland Limited / Google Ireland Limited (Social Login):** Prüfung von Authentifizierungsdaten als eigenständige Verantwortliche (nur beim vom Nutzer gewählten Login);
  * **Cloudflare, Inc. (Cloudflare Workers und KV):** kryptografische Token-Verifizierung, technisches Routing zu Open Food Facts und GitHub Releases (im Web), Durchsetzung von Einreichungslimits (`rl:<uid>:<Datum>`) und etwaigen Sperren (`ban:<uid>`), Durchleitung von Produktbeiträgen und vom Nutzer bestätigten Fotos;
  * **GitHub, Inc. (GitHub Pages und GitHub Releases):** statische Auslieferung der Web-App und der Offline-SQLite-Datenbankpakete (unter Erhebung ausschließlich technischer Verbindungsmetadaten);
  * **Open Food Facts:** Produktdatenabfrage sowie freiwillige Entgegennahme neuer Produkte und komprimierter Fotos, die vom authentifizierten Nutzer veröffentlicht werden (mit pseudonymisierter `app_uuid` und Anwendungskonto `OFF_USER_ID`, ohne Klartext-PII);
  * **Google ML Kit SDK (Android/iOS):** keine Übermittlung von Bildern oder OCR-Text; das SDK übermittelt an Google ggf. ausschließlich technische Diagnose- und Fehlermetriken gemäß §§ 8 und 14.7.

---

# 3. Besondere Kategorien personenbezogener Daten (Art. 9 DSGVO)

GlutiEnd ermöglicht es dem Nutzer, spezifische persönliche Präferenzen zur Abfrage von Lebensmittelinformationen festzulegen. Solche Einstellungen können Rückschlüsse auf den Gesundheitszustand oder besondere Ernährungsbedürfnisse des Nutzers zulassen und daher **besondere Kategorien personenbezogener Daten** im Sinne von **Art. 9 der Verordnung (EU) 2016/679 (DSGVO)** darstellen.

Die in der Anwendung verfügbaren Einstellungen sind:

* **Zusatzstoffwarnung**: erzeugt einen Warnhinweis bei Zutaten wie modifizierter Stärke oder Aromen, deren Herkunft nicht angegeben ist, damit der Nutzer weitere Prüfungen vornehmen kann.
* **Strenger Kreuzkontaminationsfilter**: kennzeichnet jedes Lebensmittel als **„Verboten“**, dessen Etikett Hinweise wie **„kann Spuren von Gluten enthalten“** oder gleichwertige Formulierungen zu einer möglichen Glutenkontamination trägt.
* **Laktoseintoleranz**: prüft auf das Vorhandensein von Zutaten wie Laktose, Butter, Milchpulver oder Molke und weist entsprechend der Anwendungsfunktionalität auf deren mögliches Vorhandensein hin.

Beim **ersten Start der Anwendung** sind standardmäßig ausschließlich folgende allgemeine Vorsichtsoptionen aktiviert:

* Zusatzstoffwarnung;
* Strenger Kreuzkontaminationsfilter.

Die Option **Laktoseintoleranz** ist zunächst deaktiviert und kann jederzeit vom Nutzer aktiviert werden.

Die Verarbeitung dieser Angaben als personalisierte Präferenz mit Bezug zum Gesundheitszustand erfolgt **ausschließlich nach ausdrücklicher Einwilligung des Nutzers** gemäß **Art. 9 Abs. 2 lit. a DSGVO**.

Der Nutzer kann die genannten Einstellungen jederzeit entsprechend seinen persönlichen Bedürfnissen ändern, aktivieren oder deaktivieren.

Diese Entscheidungen erfolgen in eigener Verantwortung des Nutzers, der anerkennt, dass GlutiEnd ausschließlich ein **informatives Hilfsmittel** ist und Folgendes nicht ersetzt:

* die Überprüfung der Produktetiketten;
* die vom Hersteller bereitgestellten Informationen;
* den Rat eines Arztes oder einer anderen qualifizierten medizinischen Fachkraft.

Eine Änderung der Einstellungen sowie die Nutzung der von der Anwendung bereitgestellten Informationen erfolgen daher **auf alleiniges Risiko des Nutzers**.

Der Nutzer kann seine Präferenzen jederzeit ändern oder eine zuvor erteilte Einwilligung widerrufen, ohne dass die Rechtmäßigkeit der bis zum Widerruf erfolgten Verarbeitung berührt wird.

---

# 4. Zwecke der Verarbeitung

Die über GlutiEnd erhobenen personenbezogenen Daten werden zu folgenden Zwecken verarbeitet:

* Ermöglichung des Barcode-Scannens und des Abrufs von Informationen zu Lebensmitteln;
* Ermöglichung des Produktabrufs auch ohne Internetverbindung mittels der gegebenenfalls vom Nutzer heruntergeladenen lokalen Datenbank sowie automatische Hintergrundsynchronisierung und -überprüfung von Informationen zu offline gescannten Produkten bei Wiederherstellung der Verbindung;
* Ermöglichung der Personalisierung der Nutzererfahrung durch Konfiguration von Ernährungspräferenzen und Anwendungseinstellungen;
* Ermöglichung der Datensynchronisierung zwischen verschiedenen Geräten für authentifizierte Nutzer;
* Ermöglichung der Teilnahme an der internen Community durch Einreichen, Verwalten, Bewerten (Abstimmen) und Einsehen von Produktmeldungen;
* Ermöglichung für authentifizierte Nutzer, zur öffentlichen kollaborativen Datenbank **Open Food Facts** beizutragen, einschließlich Eingabeunterstützung durch **lokal auf dem Gerät ausgeführte OCR**;
* Verwaltung der Authentifizierung über externe Anbieter wie Google und Facebook;
* Gewährleistung des ordnungsgemäßen technischen Betriebs der Anwendung, der Infrastruktursicherheit und des Schutzes der verarbeiteten Daten;
* Verhinderung von Missbrauch, Spam, Manipulationen von Abstimmungen oder Meldungen, unzulässigem Überschreiben von Produkten (z. B. HTTP-`409`-Konfliktprüfungen) und Verstößen gegen die Nutzungsbedingungen mittels kryptografischer Token-Prüfung, *Rate Limiting* und Mechanismen zur vorübergehenden Sperrung/Aufhebung.

---

# 5. Rechtsgrundlage der Verarbeitung

Jeder Verarbeitungsprozess stützt sich auf eine spezifische Rechtsgrundlage der DSGVO:

* **Besondere Kategorien personenbezogener Daten (Ernährungs-/Gesundheitspräferenzen, § 3):** ausdrückliche Einwilligung der betroffenen Person (**Art. 9 Abs. 2 lit. a DSGVO**), jederzeit frei widerruflich.
* **Erbringung des Hauptdienstes (Barcode-Scan, Online-/Offline-Abruf, Hintergrundüberprüfung, lokale Speicherung, Authentifizierung, Cloud-Synchronisierung in Firestore, interne Meldungen):** Erfüllung des vom Nutzer angeforderten Dienstes und Maßnahmen im Zusammenhang mit den Nutzungsbedingungen (**Art. 6 Abs. 1 lit. b DSGVO**).
* **Freiwillige Einreichung neuer Produkte und Fotos bei Open Food Facts:** Erfüllung des vom Nutzer ausdrücklich angeforderten Dienstes (**Art. 6 Abs. 1 lit. b DSGVO**) sowie freiwillige Handlung und ausdrückliche Einwilligung des Nutzers vor der Übermittlung zur öffentlichen Bereitstellung der Inhalte und Fotos unter offenen Lizenzen (**Art. 6 Abs. 1 lit. a DSGVO**).
* **Infrastruktursicherheit, Missbrauchsprävention und Pseudonymisierung:** berechtigtes Interesse des Verantwortlichen (**Art. 6 Abs. 1 lit. f DSGVO**) nach Abwägung von Verhältnismäßigkeit und Minimierung, insbesondere in Bezug auf:
  * kryptografische Verifizierung des Firebase ID Tokens und Anti-Spam-Schutz bei Meldungen und Abstimmungen;
  * tägliches *Rate Limiting* (Schlüssel `rl:<uid>:<Datum>` in Cloudflare KV), Verhinderung unzulässiger Überschreibungen (`409`) und Verwaltung etwaiger Sperrungen der Beitragsfunktion (Schlüssel `ban:<uid>` in Cloudflare KV);
  * Pseudonymisierung der Nutzerkennung mittels gesalzenem kryptografischem Hash (`SHA256(uid + salt)`) zum Schutz der realen Identität des Nutzers gegenüber Open Food Facts.
* **Rechtliche Verpflichtungen:** Erfüllung rechtlicher Verpflichtungen nach anwendbarem EU- oder nationalem Recht (**Art. 6 Abs. 1 lit. c DSGVO**), sofern einschlägig.
* **Technisch zwingend erforderliche lokale Speichertechnologien (*SharedPreferences*, *LocalStorage*, technische Cookies):** Ausnahme vom Einwilligungserfordernis nach der ePrivacy-Richtlinie und **Art. 122 Abs. 1 des italienischen Gesetzesdekrets Nr. 196/2003**, da sie für die Erbringung des angeforderten Dienstes zwingend erforderlich sind.

---

# 6. Minderjährige

Die Nutzung von GlutiEnd ist Personen unter **14 Jahren** untersagt.

Gemäß **Art. 8 DSGVO** und **Art. 2-quinquies des italienischen Datenschutzkodex (Gesetzesdekret Nr. 196/2003 in der Fassung des Gesetzesdekrets Nr. 101/2018)** über die digitale Einwilligung Minderjähriger richtet sich die Anwendung nicht an Nutzer unter 14 Jahren und erhebt nicht wissentlich personenbezogene Daten solcher Personen.

Erlangt der Verantwortliche Kenntnis davon, dass Daten einer Person unter 14 Jahren vorliegen, wird er diese unverzüglich löschen.

---

# 7. Zugriff auf Gerätefunktionen und -informationen

Um die ordnungsgemäße Funktion der angebotenen Features zu gewährleisten, kann GlutiEnd auf bestimmte Funktionen und Informationen des Nutzergeräts zugreifen.

## Kamera und Bildauswahl

Die Kamera (sowie gegebenenfalls die Bildauswahl aus der Galerie, sofern vom Nutzer verwendet) wird für **zwei streng voneinander getrennte Zwecke** eingesetzt:

* **1. Scannen von Barcodes (ausschließlich lokale Verarbeitung):**
  * Die Kamera wird ausschließlich zum Erkennen und Dekodieren von Produktbarcodes verwendet.
  * Während des Barcode-Scans erfasste Bilder **werden weder gespeichert noch übermittelt oder für andere Zwecke als die lokale Dekodierung verwendet**.

* **2. Hinzufügen eines neuen Produkts auf Open Food Facts (nur authentifizierte Nutzer):**
  * Der Nutzer kann Fotos des Produkts und seines Etiketts aufnehmen oder auswählen, um dessen Aufnahme in die öffentliche Datenbank **Open Food Facts** vorzuschlagen.
  * Das perspektivische Zuschneiden, die JPEG-Komprimierung und die optische Zeichenerkennung (**On-Device-OCR**, ausgeführt über `google_mlkit_text_recognition` auf Android und iOS; in der Web-Version deaktiviert) erfolgen **ausschließlich lokal auf dem Gerät des Nutzers**.
  * Die auf dem Gerät für die OCR-Ausführung erstellte temporäre Datei wird nach Abschluss der Verarbeitung **sofort gelöscht**; **weder Fotos noch extrahierte Texte werden an Cloud-OCR-Dienste übermittelt**.
  * **Erst nach ausdrücklicher Prüfung und Bestätigung durch den Nutzer** werden die ausgewählten komprimierten Bilder und bestätigten Textdaten über den **Cloudflare Workers**-Proxy zur öffentlichen Veröffentlichung unter der Lizenz **CC BY-SA 3.0** an **Open Food Facts** übermittelt.
  * **Wichtiger Datenschutzhinweis:** Da übermittelte Bilder auf Open Food Facts öffentlich und frei zugänglich werden, wird der Nutzer ausdrücklich aufgefordert, **auf den aufgenommenen oder ausgewählten Fotos keine Gesichter, Hände, Personen, Kassenbons, Dokumente, Kennzeichen, persönlichen Etiketten oder sonstigen personenbezogenen Daten abzubilden**.

---

## Internetverbindung

Sofern erforderlich, prüft die Anwendung den **Status und die Art der Internetverbindung** (z. B. **WLAN gegenüber mobilen Daten**), um festzustellen, ob Online-Funktionen genutzt werden können, und um die Einstellung **Nur WLAN** (unter Android) bzw. die Einstellungen zum Schutz mobiler Daten (im Web) zu respektieren, bevor Offline-Kataloge heruntergeladen oder eine Hintergrundsynchronisierung und -überprüfung offline gescannter Produkte durchgeführt wird.

Eine Internetverbindung ist insbesondere erforderlich, um:

* sich über die unterstützten Anbieter zu authentifizieren;
* die Daten authentifizierter Nutzer zu synchronisieren;
* auf die von der Anwendung genutzten Cloud-Dienste zuzugreifen;
* Produktinformationen und Offline-Kataloge abzurufen, zu prüfen und zu aktualisieren;
* das Einsehen und Absenden von Community-Meldungen sowie neuen Produkten an Open Food Facts zu ermöglichen.

Verbindungsstatus und -art werden ausschließlich zur technischen Funktionssteuerung und zur Begrenzung des Datenverbrauchs des Nutzers verwendet und weder gespeichert noch für Profiling oder Tracking genutzt.

---

## System-Theme

Die Berechtigung bezüglich des System-Themes wird ausschließlich dazu verwendet, die grafische Oberfläche der Anwendung automatisch an den auf dem Nutzergerät eingestellten hellen oder dunklen Modus anzupassen.

---

## Gerätesprache und Sprache der Benutzeroberfläche

Beim ersten Start kann die Anwendung die auf dem Gerät eingestellte Sprache auslesen, um die Sprache der Benutzeroberfläche automatisch festzulegen.

Die so ermittelte Sprache wird zur Konfiguration der Oberfläche verwendet und kann für authentifizierte Nutzer in der mit dem Konto verknüpften Datenbank gespeichert werden, um die Präferenz beizubehalten und zwischen Geräten zu synchronisieren.

Die Sprache der Benutzeroberfläche wird nicht für Profiling-, Tracking- oder Werbezwecke verwendet.

---

# 8. Keine Werbung, kein Tracking und kein Profiling

GlutiEnd verfolgt eine strikte Politik zum Schutz der Privatsphäre der Nutzer.

Die Anwendung:

* ist vollständig kostenlos;
* enthält keine Werbung;
* verwendet keine kommerziellen oder verhaltensbezogenen Analyse-Tools;
* verwendet kein Google Analytics;
* verwendet kein Firebase Crashlytics;
* führt kein Nutzer-Profiling durch;
* betreibt kein App-übergreifendes oder Website-übergreifendes Tracking;
* verkauft keine personenbezogenen Daten;
* gibt keine personenbezogenen Daten zu kommerziellen oder Marketingzwecken an Dritte weiter.

**Hinweise zu technischen Komponenten Dritter**

* **Google ML Kit (`google_mlkit_text_recognition`):** Die OCR wird **vollständig lokal (on-device)** ausgeführt, ohne Übermittlung von Fotos oder extrahierten Texten an Google Cloud OCR-Server und ohne Nutzung für Werbung oder Profiling. Wie vom Anbieter für ML Kit SDKs unter Android dokumentiert, kann die Bibliothek jedoch eigenständig (über verschlüsselte HTTPS-Verbindung und ohne Weitergabe an Dritte) begrenzte technische Diagnose- und Nutzungsmetriken zum SDK an Google übermitteln (z. B. Gerätemodell, App-/OS-Version, installationsbezogene Kennungen ohne Zweck einer eindeutigen Nutzeridentifizierung, Ereignistypen und Fehlercodes), ausschließlich zur technischen Diagnose des SDKs selbst.
* **Cloudflare Workers (`glutiend-off-proxy`):** Der Edge-Proxy wird ausschließlich als technischer Vermittler für Netzwerk, Sicherheit, CORS- / `User-Agent`-Handling, kryptografische Token-Prüfung und *Rate Limiting* eingesetzt — ohne jeden Zweck der Analytik, des Verhaltens-Trackings oder des kommerziellen Profilings.

---

# 9. Speicherdauer

## 9.1 Anonyme Nutzer

Wenn der Nutzer GlutiEnd ohne Authentifizierung verwendet, verbleiben personenbezogene Daten und konfigurierte Präferenzen ausschließlich lokal auf dem Gerät über **SharedPreferences** (bzw. *LocalStorage* im Web).

Diese Daten werden gespeichert, bis:

* der Nutzer sie über die in der Anwendung verfügbaren Funktionen löscht;
* die Anwendung deinstalliert wird;
* das Gerät zurückgesetzt wird oder lokale Daten gelöscht werden.

An die Community übermittelte Produktmeldungen stellen eine gesonderte Verarbeitung dar und werden in der Cloud-Datenbank der Anwendung so lange aufbewahrt, wie sie für die Einsichtnahme durch andere Nutzer nützlich sind oder bis sie wegen Veralterung oder Moderation entfernt werden.

---

## 9.2 Lokale Datenbank für die Offline-Nutzung

Die in der Offline-Datenbank enthaltenen Produktdaten werden lokal auf dem Gerät gespeichert, bis der Nutzer:

* die Datenbank über die in der Anwendung verfügbaren Funktionen löscht;
* die Datenbank durch eine andere Konfiguration oder ein anderes *Tier* ersetzt;
* die Anwendung deinstalliert;
* die entsprechenden lokalen Daten löscht, sofern vom Betriebssystem vorgesehen.

---

## 9.3 Authentifizierte Nutzer

Für authentifizierte Nutzer werden die Daten mittels einer **dualen Speicherung** aufbewahrt:

* lokal auf dem Gerät des Nutzers, um eine schnelle Nutzung der Anwendung zu ermöglichen;
* in der Cloud-Datenbank Cloud Firestore, um die Synchronisierung der Informationen zwischen verschiedenen Geräten und die Aufrechterhaltung der kontobezogenen Funktionen zu ermöglichen.

Die mit dem Konto verknüpften Daten werden bis zu ihrer Löschung gemäß § 10 aufbewahrt.

---

## 9.4 Technische Daten in Cloudflare KV

Die in **Cloudflare KV** für die Produktbeitragsfunktion gespeicherten technischen Schlüssel unterliegen folgenden Aufbewahrungsfristen:

* **Rate-Limiting-Schlüssel (`rl:<uid>:<Datum>`):** automatische Speicherung mit einer **TTL von 24 Stunden**, nach deren Ablauf der Schlüssel automatisch von den Cloudflare-KV-Systemen gelöscht wird.
* **Sperr-/Ban-Schlüssel (`ban:<uid>`):** Speicherung für den Zeitraum, der zur Wahrung der Dienstsicherheit, der Integrität der kollaborativen Datenbank und zur Verhinderung wiederholten Missbrauchs zwingend erforderlich ist, längstens jedoch bis zur Aufhebung der Sperre oder maximal für **24 Monate** ab dem Datum der Verhängung oder der letzten begründeten Feststellung eines Verstoßes, vorbehaltlich abweichender gesetzlicher Pflichten oder der Erforderlichkeit zur Geltendmachung, Ausübung oder Verteidigung von Rechtsansprüchen. Die Maßnahme unterliegt einer regelmäßigen Überprüfung oder einer Überprüfung auf begründeten Antrag der betroffenen Person; die Aufbewahrung der technischen Kennung während der Sperrdauer dient der Verhinderung betrügerischer Umgehungsversuche oder einer missbräuchlichen Wiederverwendung des Beitragsdienstes.

---

## 9.5 Auf Open Food Facts veröffentlichte Daten

Die freiwillig an **Open Food Facts** übermittelten Lebensmitteldaten, Fotos und die pseudonymisierte Kennung (`app_uuid`) werden von Open Food Facts als eigenständigem Verantwortlichem gemäß dessen eigenen Aufbewahrungsrichtlinien ([https://world.openfoodfacts.org/privacy](https://world.openfoodfacts.org/privacy)) und entsprechend dem öffentlichen, kollaborativen Charakter der Datenbank unter offenen Lizenzen (ODbL 1.0, DbCL 1.0 und CC BY-SA 3.0) gespeichert.

---

## 9.6 Technische Netzwerk- und Auslieferungsprotokolle

Technische Verbindungsmetadaten und Infrastruktur-Logs, die beiläufig von Netzwerk- und Hosting-Anbietern (**Cloudflare, Inc.** und **GitHub, Inc. / GitHub B.V.**) zur Gewährleistung von Sicherheit, Verfügbarkeit und Dienstbereitstellung verarbeitet werden, werden für die in den jeweiligen DPAs und Sicherheitsrichtlinien vorgesehenen begrenzten technischen Zeiträume aufbewahrt.

---

# 10. Recht auf Löschung und Kontoverwaltung (Art. 17 DSGVO)

Dem Nutzer stehen zwei verschiedene Möglichkeiten zur Verwaltung der Löschung seiner beim Verantwortlichen gespeicherten Daten zur Verfügung, unbeschadet der Beschränkungen hinsichtlich bereits auf Open Food Facts veröffentlichter Inhalte.

## 10.1 Kontolöschung über die interne Funktion der Anwendung

Nutzt der Nutzer die in GlutiEnd verfügbare interne Funktion zur Kontolöschung (nach Prüfung einer aktuellen Sitzung), führt die Anwendung nacheinander folgende Schritte aus:

* Löschung der mit der `uid` verknüpften Dokumente in **Cloud Firestore** (Einstellungen, Ernährungspräferenzen und Scan-Verlauf) sowie Anonymisierung etwaiger eingereichter interner Community-Meldungen (Entfernung der Verknüpfung zur `uid`);
* Löschung des entsprechenden **Firebase-Authentication-Profils**, wodurch die Verknüpfung mit E-Mail, Vorname, Nachname und etwaigen Anbieterdaten endgültig aufgehoben wird;
* Löschung der für dieses Konto lokal auf dem Gerät gespeicherten Daten.

Die Löschung über die interne Funktion **entfernt nicht automatisch** etwaige technische Schlüssel in **Cloudflare KV** (`rl:<uid>:<Datum>`, der nach 24 Stunden automatisch abläuft, oder etwaige `ban:<uid>`-Schlüssel gemäß § 9.4) sowie bereits auf **Open Food Facts** veröffentlichte Beiträge (Daten und Fotos, § 10.3). Sollte aufgrund von Netzwerkfehlern oder Teilunterbrechungen während des Vorgangs ein Datensatz in Cloud Firestore verbleiben, kann der Nutzer die vollständige Prüfung und Entfernung gemäß § 10.2 beantragen.

---

## 10.2 Vollständige und endgültige Löschung der Daten (Data Wipe)

Wünscht der Nutzer die vollständige und endgültige physische Löschung aller seiner Kennung zugeordneten Datensätze in den vom Verantwortlichen kontrollierten Cloud-Systemen, muss er einen ausdrücklichen Antrag richten an:

**supporto-glutiend@googlegroups.com**

Der Antrag muss **vor der Löschung des Profils über die Anwendung** unter Verwendung derselben E-Mail-Adresse gestellt werden, die mit dem für den Zugang genutzten Konto verknüpft ist, damit der Verantwortliche die Identität des Antragstellers überprüfen und die zugehörige `uid` eindeutig ermitteln kann.

Löscht der Nutzer zuvor sein Profil über die Anwendung, ohne einen *Data-Wipe*-Antrag gestellt zu haben, ist es möglicherweise nicht mehr möglich, die Identität des Antragstellers zu prüfen und die dem gelöschten Konto zuvor zugeordneten Daten aufzufinden.

Nach Identitätsprüfung (und unverzüglich, spätestens jedoch innerhalb von **1 Monat** nach Eingang gemäß Art. 12 Abs. 3 DSGVO) veranlasst der Verantwortliche die endgültige Löschung:

* der mit der `uid` verknüpften Dokumente in Cloud Firestore;
* etwaiger verbleibender technischer Schlüssel, die mit der `uid` in **Cloudflare KV** verknüpft sind (einschließlich eines etwaigen Schlüssels `rl:<uid>:<Datum>`, sofern vor Ablauf der automatischen 24-Stunden-Frist noch aktiv), **vorbehaltlich der etwaigen vorübergehenden Beibehaltung eines aktiven `ban:<uid>`-Schlüssels**, soweit dies zum Schutz der Anti-Missbrauchs-Sicherheit oder zur Geltendmachung, Ausübung oder Verteidigung von Rechtsansprüchen gemäß **Art. 17 Abs. 3 lit. e)** und **Art. 6 Abs. 1 lit. f DSGVO** unter Beachtung des Minimierungsgrundsatzes zwingend erforderlich und verhältnismäßig ist.

---

## 10.3 Grundlegende Beschränkung des Rechts auf Löschung gegenüber Open Food Facts

**Der Nutzer wird ausdrücklich darauf hingewiesen, dass Produktdaten und Fotos nach ihrer Bestätigung, Übermittlung und Veröffentlichung auf Open Food Facts die technische und rechtliche Kontrolle des Verantwortlichen verlassen** und Teil einer öffentlichen Datenbank werden, die von **Open Food Facts** (als **eigenständigem Verantwortlichem**) unter freien und unwiderruflichen Lizenzen (**ODbL 1.0 / DbCL 1.0 / CC BY-SA 3.0**) betrieben wird.

Folglich gilt:

* **Weder die In-App-Kontolöschung noch ein an den Verantwortlichen gerichteter *Data-Wipe*-Antrag löscht bereits auf Open Food Facts veröffentlichte Produkte oder Fotos** noch Kopien, die aufgrund dieser offenen Lizenzen bereits rechtmäßig von Dritten extrahiert oder weiterverbreitet wurden;
* für sämtliche Anträge auf Auskunft, Berichtigung oder Löschung (Art. 15–17 DSGVO) bezüglich Inhalten auf Open Food Facts hat sich der Nutzer direkt an **Open Food Facts** unter **`privacy@openfoodfacts.org`** zu wenden, im Rahmen des geltenden Rechts, der Datenschutzerklärung von Open Food Facts und der Eigenheiten der anwendbaren offenen Lizenzen.

---

# 11. Rechte der betroffenen Person

Gemäß den Artikeln 15–22 DSGVO kann die betroffene Person jederzeit das Recht ausüben:

* eine Bestätigung darüber zu verlangen, ob sie betreffende personenbezogene Daten verarbeitet werden, und Auskunft über diese Daten zu erhalten (Art. 15 DSGVO);
* die Berichtigung unrichtiger oder die Vervollständigung unvollständiger Daten zu verlangen (Art. 16 DSGVO);
* die Löschung von Daten in den gesetzlich vorgesehenen Fällen und vorbehaltlich der Grenzen gemäß § 10.3 zu verlangen (Art. 17 DSGVO);
* die Einschränkung der Verarbeitung zu verlangen (Art. 18 DSGVO);
* ihre Daten, sofern anwendbar, in einem strukturierten, gängigen und maschinenlesbaren Format zu erhalten (Art. 20 DSGVO);
* aus Gründen, die sich aus ihrer besonderen Situation ergeben, Widerspruch gegen die Verarbeitung auf Grundlage des berechtigten Interesses des Verantwortlichen einzulegen (Art. 21 DSGVO);
* eine zuvor erteilte Einwilligung jederzeit zu widerrufen, ohne dass die Rechtmäßigkeit der aufgrund der Einwilligung bis zum Widerruf erfolgten Verarbeitung berührt wird (Art. 7 Abs. 3 DSGVO);
* Beschwerde beim **italienischen Garante per la Protezione dei Dati Personali** ([https://www.garanteprivacy.it](https://www.garanteprivacy.it)) oder bei der zuständigen Aufsichtsbehörde des Mitgliedstaats ihres gewöhnlichen Aufenthaltsorts oder Arbeitsplatzes einzureichen (Art. 77 DSGVO).

Zur Ausübung Ihrer Rechte können Sie den Verantwortlichen kontaktieren unter:

**supporto-glutiend@googlegroups.com**

Der Verantwortliche beantwortet Anfragen unverzüglich, in jedem Fall jedoch innerhalb von **1 Monat** nach Eingang (verlängerbar um weitere 2 Monate in besonders komplexen Fällen nach Benachrichtigung der betroffenen Person gemäß Art. 12 Abs. 3 DSGVO).

---

# 12. Datensicherheit

Personenbezogene Daten werden mittels IT-Systemen sowie geeigneter technischer und organisatorischer Maßnahmen verarbeitet, um Vertraulichkeit, Integrität, Verfügbarkeit und Belastbarkeit gemäß **Art. 32 DSGVO** zu gewährleisten.

Zu den wesentlichen ergriffenen Maßnahmen zählen:

* **Transportverschlüsselung** mittels HTTPS/TLS-Protokollen für sämtliche Kommunikation zwischen Anwendung, Edge-Proxy und Cloud-Diensten;
* **Pseudonymisierung** der Nutzerkennung durch gesalzenen kryptografischen Hash (`SHA256(uid + salt)`) vor Weiterleitung von Beiträgen an Open Food Facts;
* **server-/edge-seitige kryptografische Verifizierung des Firebase ID Tokens** durch Cloudflare Workers vor Verarbeitung jeglicher Beitragsanfrage;
* **sofortige Löschung temporärer OCR-Dateien** auf dem Gerät nach Abschluss der lokalen Verarbeitung;
* **Härtung der Firestore Security Rules** mit granularen Berechtigungsprüfungen, struktureller Validierung und Anti-Spam-Limits für Meldungen und Abstimmungen;
* **tägliches Rate Limiting** sowie Konflikt- und Sperrmechanismen zur Verhinderung von Überschreibungen oder Missbrauch;
* Beschränkung des Zugriffs auf Cloud-Daten ausschließlich auf berechtigte Stellen durch die von Firebase und Cloudflare bereitgestellten Sicherheitsmaßnahmen.

---

# 13. Änderungen dieser Datenschutzerklärung

Der Verantwortliche behält sich das Recht vor, diese Datenschutzerklärung zu ändern oder zu aktualisieren, um sie anzupassen an:

* Gesetzesänderungen oder Verfügungen von Aufsichtsbehörden;
* technische Weiterentwicklungen der Anwendung oder der eingesetzten Anbieter;
* Änderungen der Modalitäten oder Zwecke der Verarbeitung personenbezogener Daten.

Die aktualisierte Fassung wird innerhalb der Anwendung und auf der offiziellen Website von GlutiEnd unter Angabe der neuen Versionsnummer und des Datums der letzten Aktualisierung bereitgestellt. Bei wesentlichen Änderungen, die Verarbeitungen oder Empfänger von Daten betreffen, fordert die Anwendung eine erneute Kenntnisnahme und — soweit erforderlich — eine erneute Zustimmung sowie ausdrückliche Einwilligung des Nutzers an.

---

# 14. Dienstleister und Datenübermittlung

Zur Bereitstellung der von GlutiEnd angebotenen Funktionen bedient sich der Verantwortliche qualifizierter Technologieanbieter, die personenbezogene Daten ausschließlich in dem Umfang verarbeiten, der zur Erbringung der beschriebenen Dienste zwingend erforderlich ist.

## 14.1 Cloud-Infrastruktur (Google Firebase)

Für die Funktionen Authentifizierung und Datenspeicherung nutzt GlutiEnd die Plattform **Google Firebase**, bereitgestellt von **Google Ireland Limited**, Gordon House, Barrow Street, Dublin 4, Irland.

Insbesondere nutzt die Anwendung:

* **Firebase Authentication** zur Verwaltung der Nutzerauthentifizierung;
* **Cloud Firestore** zur Speicherung und Synchronisierung der Daten authentifizierter Nutzer sowie der Community-Meldungen.

Für Verarbeitungen im Auftrag des Verantwortlichen im Rahmen der Firebase-Dienste **handelt Google Ireland Limited als Auftragsverarbeiter gemäß Art. 28 DSGVO**. Unberührt bleiben etwaige Verarbeitungstätigkeiten, bei denen Google gemäß der offiziellen Firebase-Datenschutzdokumentation als eigenständiger Verantwortlicher handelt.

---

## 14.2 Datenlokalisierung und Übermittlungen in Drittländer (Firebase)

Die von GlutiEnd genutzte **Cloud Firestore**-Datenbank ist in der europäischen Multi-Region konfiguriert:

**`eur3` – Europa (`europe-west1` Belgien und `europe-west4` Niederlande, mit *Witness*-Region `europe-north1` Finnland)**

was einer vollständig innerhalb der Europäischen Union gelegenen Infrastruktur entspricht.

Sofern Google technische Übermittlungen personenbezogener Daten in Länder außerhalb des Europäischen Wirtschaftsraums (EWR) vornimmt, erfolgen diese unter Einhaltung der Art. 44 ff. DSGVO und abgesichert durch anerkannte Instrumente, darunter:

* das **EU-US Data Privacy Framework (DPF)**, sofern anwendbar;
* die von der Europäischen Kommission genehmigten **Standardvertragsklauseln (SCC)**.

---

## 14.3 Authentifizierungsdienste über externe Anbieter (Social Login)

Der Nutzer kann sich authentifizieren über:

* Google;
* Facebook.

Während des Authentifizierungsvorgangs handeln:

* **Google Ireland Limited**;
* **Meta Platforms Ireland Limited**

als **eigenständige Verantwortliche**, beschränkt auf die Tätigkeiten, die zur Prüfung der Zugangsdaten, Verwaltung der digitalen Identität und Erbringung des Authentifizierungsdienstes erforderlich sind.

GlutiEnd erhält ausschließlich die für die Erstellung und Verwaltung des Kontos erforderlichen Daten (Vorname, Nachname, E-Mail-Adresse und ggf. verfügbare Telefonnummer). Für jede weitere direkt von den externen Anbietern durchgeführte Verarbeitung wird auf deren jeweilige offizielle Datenschutzerklärung (Google Privacy Policy und Meta Privacy Policy) verwiesen.

---

## 14.4 Cloudflare, Inc. (Edge-Proxy-Infrastruktur und Rate Limiting – Workers und KV)

Für das sichere Routing von Web-Anfragen (an Open Food Facts und GitHub Releases), die Abwicklung von Produktbeiträgen (Mobil und Web), die Verifizierung von Firebase-Tokens sowie das *Rate Limiting* / die Sperrverwaltung über KV nutzt GlutiEnd die Dienste **Cloudflare Workers** und **Cloudflare KV** der **Cloudflare, Inc.** (mit Sitz in den Vereinigten Staaten).

* **Datenschutzrechtliche Rolle:** Für die Verarbeitung personenbezogener Daten im Auftrag des Verantwortlichen über die Dienste Workers und KV **handelt Cloudflare, Inc. als Auftragsverarbeiter gemäß Art. 28 DSGVO** auf Grundlage des **Cloudflare Customer Data Processing Addendum (DPA)**. Für eigene spezifische Infrastrukturaktivitäten (wie die administrative Verwaltung des Kundenkontos oder den allgemeinen Schutz seines globalen Netzwerks) kann Cloudflare im Rahmen seiner eigenen Datenschutzerklärung als eigenständiger Verantwortlicher handeln.
* **Verarbeitete Daten:** technische Verbindungsmetadaten (z. B. IP-Adresse), Firebase ID Token (nur zur Verifizierung), `uid` (zur Verwaltung der technischen Schlüssel `rl:<uid>:<Datum>` und `ban:<uid>` in KV), Produkt-Payload sowie komprimierte Fotos bei der Durchleitung an Open Food Facts.
* **Übermittlungen außerhalb des EWR:** Angesichts der verteilten Struktur des globalen Cloudflare-Netzwerks können Daten auch außerhalb des EWR (einschließlich der Vereinigten Staaten) verarbeitet werden. Solche Übermittlungen werden gemäß Art. 44 ff. DSGVO durch die Zertifizierung nach dem **EU-US Data Privacy Framework (DPF)** (sofern anwendbar) sowie durch die von der Europäischen Kommission genehmigten **Standardvertragsklauseln (SCC – Modul 2: Controller-to-Processor)** geregelt, ergänzt um die im Cloudflare-DPA vorgesehenen technischen und organisatorischen Maßnahmen.

---

## 14.5 GitHub, Inc. und GitHub B.V. (Hosting der Web-App und Download der Offline-Datenbanken – GitHub Pages und GitHub Releases)

Für die Bereitstellung der Web-Version von GlutiEnd (**GitHub Pages**) und die Verteilung der SQLite-Dateien der Offline-Kataloge (**GitHub Releases**) nutzt der Verantwortliche die Infrastruktur der **GitHub, Inc.** (88 Colin P. Kelly Jr. St., San Francisco, CA, Vereinigte Staaten) sowie, für Nutzer im Europäischen Wirtschaftsraum (EWR), der **GitHub B.V.** (Prins Bernhardplein 200, 1097JB Amsterdam, Niederlande).

* **Datenschutzrechtliche Rolle:** GitHub verarbeitet technische Daten im Zusammenhang mit der statischen Auslieferung der Seite und der heruntergeladenen Pakete sowie der Sicherheit seiner Plattform gemäß dem *GitHub General Privacy Statement* (wobei GitHub hinsichtlich der Infrastruktur- und Sicherheitsprotokolle seiner Plattform als eigenständiger Verantwortlicher handelt).
* **Verarbeitete Daten:** ausschließlich technische Verbindungsmetadaten (z. B. IP-Adresse, *User-Agent* und technische Download-Logs), die zur Auslieferung der vom Browser oder der Anwendung angeforderten statischen Dateien erforderlich sind (im Web über den Cloudflare-Workers-Proxy geleitet). Es werden weder Gesundheitsdaten noch GlutiEnd-Kontodaten an GitHub übermittelt.
* **Übermittlungen außerhalb des EWR:** abgesichert gemäß Art. 44 ff. DSGVO durch die Zertifizierung von GitHub nach dem **EU-US Data Privacy Framework (DPF)** und/oder die in den offiziellen GitHub-Bedingungen vorgesehenen **Standardvertragsklauseln (SCC)**.

---

## 14.6 Open Food Facts (Kollaborative Datenbank als Empfänger von Beiträgen)

Für den Abruf von Lebensmittelprodukten sowie die freiwillige Veröffentlichung neuer Produkte und Fotos, die vom authentifizierten Nutzer bestätigt wurden, interagiert GlutiEnd mit **Open Food Facts**, einem gemeinnützigen Verein nach dem französischen Gesetz vom 1. Juli 1901 (*association « Loi 1901 »*) mit Sitz in **21 rue des Iles, 94100 Saint-Maur-des-Fossés, Frankreich (EU/EWR)** ([https://world.openfoodfacts.org](https://world.openfoodfacts.org)).

* **Datenschutzrechtliche Rolle:** **Eigenständiger Verantwortlicher** für alle Beiträge (Produktdaten und Fotos) sowie technische Metadaten, die auf seinem Dienst eingehen.
* **Empfangene Daten:** strukturierte Lebensmitteldaten, vom Nutzer ausgewählte komprimierte Fotos (veröffentlicht unter **CC BY-SA 3.0**), Anwendungskonto-Kennung von GlutiEnd (`OFF_USER_ID`) sowie pseudonymisierte Kennung **`app_uuid` (`SHA256(uid + salt)`)**. **Es werden keine Klartext-PII** (Vorname, Nachname, E-Mail, Telefonnummer oder Firebase-`uid`) an Open Food Facts übermittelt.
* **Übermittlungen außerhalb des EWR:** Die Hauptserver des Vereins befinden sich in Frankreich (EU/EWR). Für alle Einzelheiten zur eigenständigen Verarbeitung, zu Betroffenenrechten und zu Unterauftragsverarbeitern von Open Food Facts wird auf die offizielle Datenschutzerklärung ([https://world.openfoodfacts.org/privacy](https://world.openfoodfacts.org/privacy), Kontakt **`privacy@openfoodfacts.org`**) und die Nutzungsbedingungen ([https://world.openfoodfacts.org/terms-of-use](https://world.openfoodfacts.org/terms-of-use)) verwiesen.

---

## 14.7 Google ML Kit (Lokale optische Zeichenerkennung / On-Device)

Die Funktion zum unterstützten Auslesen von Etiketten per OCR auf Android- und iOS-Geräten nutzt die Bibliothek **Google ML Kit (`google_mlkit_text_recognition`)**. Die Bildverarbeitung und Textextraktion erfolgen **ausschließlich lokal auf dem Gerät**, ohne Übermittlung von Fotos oder erkanntem Text an Google Cloud OCR-Server. Eine etwaige Übermittlung technischer Diagnose- und Fehlermetriken durch das SDK an Google erfolgt ausschließlich zu technischen Zwecken des SDKs selbst gemäß der offiziellen Entwicklerdokumentation von Google ML Kit, ohne Werbezwecke und ohne Weitergabe an Dritte.

---

# 15. Keine automatisierten Entscheidungen (Art. 22 DSGVO)

GlutiEnd verwendet von der Anwendung konfigurierte Informationsfilter und -kriterien, um Hinweise zu Lebensmitteln bereitzustellen.

Die von der Anwendung erzeugten Einstufungen, wie etwa **„Verboten“**, **„Erlaubt“**, **„Vorsicht“** oder gleichwertige Angaben, stellen ausschließlich unterstützende Informationen auf Grundlage der verfügbaren Daten und der vom Nutzer gewählten Einstellungen dar.

**Die Anwendung führt keine automatisierten Entscheidungsprozesse durch, die rechtliche Wirkung entfalten oder den Nutzer in ähnlicher Weise erheblich beeinträchtigen (Art. 22 DSGVO).**

---

# 16. Sprache der Richtlinien und Bedingungen

Diese Datenschutzerklärung sowie die Allgemeinen Nutzungsbedingungen und alle weiteren rechtlichen Dokumente zur Anwendung sind ursprünglich in **italienischer Sprache** verfasst. Etwaige Übersetzungen in andere Sprachen werden ausschließlich aus Gefälligkeit und zur Erleichterung des Verständnisses für den Nutzer bereitgestellt. Im Falle von Abweichungen, Unstimmigkeiten oder Auslegungsunterschieden zwischen der italienischen Fassung und einer übersetzten Fassung ist im gesetzlich maximal zulässigen Umfang die italienische Fassung maßgeblich.

---

# Kontakt des Verantwortlichen

**Emanuele Ciotola**

**E-Mail:**
**supporto-glutiend@googlegroups.com**
''';
