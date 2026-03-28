## Cloudflare DNS zone status by AM

**Functions**
1. Checks the specified Cloudflare DNS zone status every 1 hour.

**Triggers**
1. Triggers a *HIGH* severity event if the zone is not available via API.

<br>

[![Preview](https://i.ibb.co/mdGVNmD/Cloudflare-DNS-zone-status.png)](https://i.ibb.co/PGKMyrwp/Cloudflare-DNS-zone-status-100.png)

<br>

**Usage**

Zabbix host must be created:
1. without any interfaces;
2. linked to this template;
3. the following local macro must be defined for the created host: `{$CLOUDFLARE.ZONE_ID}`

<br>

---

*In case of any questions refer to [Cloudflare API official documentation](https://developers.cloudflare.com/api/resources/zones/methods/list/).*
