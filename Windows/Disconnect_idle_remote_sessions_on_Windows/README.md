## Disconnect idle remote sessions on Windows by AM

**Functions**
1. Disconnects idle remote users sessions on Windows machine by running Powershell script* remotely on the target hosts every 12 hours.

**Triggers**
1. Triggers an *INFORMATIVE* event if there were any users logged off by the script.

<br>

[![Preview](https://i.ibb.co/GDQnphq/Disconnect-idle-remote-sessions-on-Windows.png)](https://i.ibb.co/m5yW2f5S/Disconnect-idle-remote-sessions-on-Windows-100.png)

<br>

**Usage**

Zabbix host must be created:
1. with Zabbix Agent interface;
2. linked to this template;
3. the following local macro must be defined for the template: `{$SCRIPT.NAME}`
4. with the Powershell script* in place on the target host;

<br>

**IMPORTANT**: Zabbix Agent configuration file (*zabbix_agentd.conf*) must be changed:
```
Timeout=30
AllowKey=system.run[*]
```

<br>

---
**The script must be present in the directory on the target host specified by a local macro: `{$SCRIPT.NAME}`*