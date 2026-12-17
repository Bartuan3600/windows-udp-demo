# Windows UDP Demo

Zwei PowerShell-Skripte, um im lokalen Netz eine UTF-8-Nachricht von einem Windows-PC an einen anderen zu schicken. Keine Python-Installation nötig.

**Empfänger:** PowerShell im Projektordner öffnen und starten:

```powershell
.\receiver.ps1
```

**Sender:** Die Beispiel-IP durch die IPv4-Adresse des Empfängers ersetzen (auf dem Empfänger mit `ipconfig` nachsehen):

```powershell
.\sender.ps1 -ReceiverIP 192.168.1.2 -Message "Hallo von Windows!"
```

Standardport: UDP 5000. Bei Bedarf auf beiden PCs denselben anderen Wert mit `-Port` setzen. Den Empfänger mit Strg+C beenden. Nur in einem vertrauenswürdigen lokalen Netz verwenden. Die Skripte zeigen Text an, führen ihn nicht aus und ändern keine Firewall-Einstellungen. Falls die Firewall den Empfang blockiert, nur eine gezielte Freigabe für das Testnetz verwenden, nicht die Firewall abschalten. UDP garantiert keine Zustellung.
