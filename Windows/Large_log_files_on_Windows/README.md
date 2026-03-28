## Large log files on Windows by AM

**Functions**
1. Checks the size of log files by running Powershell script* remotely on the target hosts every 4 hours.

**Triggers**
1. Triggers an *HIGH* severity event if there any large log files are detected.

<br>

[![Preview](https://i.ibb.co/zh8ZGgwT/Large-log-files-on-Windows.png)](https://i.ibb.co/kVMMqxB0/Large-log-files-on-Windows-100.png)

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