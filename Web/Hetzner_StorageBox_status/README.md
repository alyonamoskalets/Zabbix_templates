## Hetzner StorageBox status by AM

**Functions**
1. Checks the specified Hetzner StorageBox account status every 3 hours.

**Triggers**
1. Triggers an *AVERAGE* severity event if functional statuses change.
2. Triggers a *AVERAGE* severity event if disk space is low.
3. Triggers a *HIGH* severity event if disk space is critically low.
4. Triggers a *DISASTER* severity event if cloud storage itself is not available anymore.

<br>

[![Preview](https://i.ibb.co/ycxJjmg7/Hetzner-Storage-Box-status.png)](https://i.ibb.co/4w2kg9Nh/Hetzner-Storage-Box-status-100.png)

<br>

**Usage**

Zabbix host must be created:
1. without any interfaces;
2. linked to this template;
3. the following local macros must be defined for the created host:

```
{$HETZNER.SB.API.PASSWORD}
{$HETZNER.SB.API.USERNAME}
{$HETZNER.SB.API.TOKEN}
{$HETZNER.SB.API.ID}
```

<br>

---

*In case of any questions refer to [Hetzner StorageBox API official documentation](https://docs.hetzner.cloud/reference/hetzner#storage-boxes-list-storage-boxes).*
