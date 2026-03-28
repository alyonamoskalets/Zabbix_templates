## Mounted directories on Linux by AM

**Functions**
1. Executes a Bash script* located on the target host every 1 minute.
2. Generates a JSON output.
3. Discovers all mounted directories of type CIFS.
4. Checks the availability of each mounted directory.

**Triggers**
1. Triggers a *HIGH* severity event if mounted directory has been unmounted.
2. Triggers an *AVERAGE* severity event if the destination of the mounted directory has been changed.
3. Triggers an *AVERAGE* severity event if the quantity of the mounted directories has been changed.

<br>

**Usage**

Zabbix host must be created:
1. with Zabbix Agent interface;
2. linked to this template;
3. with the Bash script* in place on the target host.

<br>

**IMPORTANT**: Zabbix Agent configuration file (*zabbix_agentd.conf*) must be changed:
```
Timeout=30 (to adjust)
AllowKey=system.run["/path/to/script"] or AllowKey=system.run[*] (consider security!)
```

<br>

---
**The script must be present in the directory on the target host specified by a local macro: `{$SCRIPT.NAME}`*