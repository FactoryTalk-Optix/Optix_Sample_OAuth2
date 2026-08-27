# Keycloak demo environment — instructions

Keycloak is reachable over HTTPS with a valid certificate issued by a
private Certificate Authority included in the package.

**Prerequisite:** Docker Desktop (Windows) or Docker Engine (Linux).

> ⚠️ **Demo environment.** The included CA is public and shared with all
> recipients of this package. It should be installed **only on test
> machines**, never on production workstations or machines connected to
> sensitive corporate networks. At the end of the evaluation, remove the
> certificate from the store (see final section).

---

## 1. Install the CA certificate

The file is located in **`certs\root_ca.crt`**.

Double-click the file, then:

1. *Install certificate...*
2. **Local computer** → Next
3. *Place all certificates in the following store* → Browse
4. Select **Trusted Root Certification Authorities**
5. Next → Finish

Alternatively, from PowerShell as administrator:

```powershell
Import-Certificate -FilePath .\certs\root_ca.crt `
  -CertStoreLocation Cert:\LocalMachine\Root
```

This operation must be performed **only once**.

> Firefox uses its own certificate store: if you use it, also import the
> certificate from Settings → Privacy & Security → Certificates.

---

## 2. Add the host name

Open **Notepad as administrator**, then open the file:

```
C:\Windows\System32\drivers\etc\hosts
```

Add this at the end:

```
<IP where the container is running>   keycloak.ftoptixdemo.oauth2
```

> If Docker is running on another machine, use that machine's IP address.

---

## 3. Start the environment

From the folder containing this file:

```
docker compose up -d
```

The first startup takes about one minute (image download and realm
import). Subsequent startups are immediate.

Service status:

```
docker compose ps
```

---

## 4. Access Keycloak

```
https://keycloak.ftoptixdemo.oauth2
```

The lock icon must be valid, with no warnings.

| User | Password |
|--------|----------|
| admin  | admin    |

---

## 5. Start the FactoryTalk Optix project

The project is already configured for this Keycloak: open it and run it.

---

## Useful commands

| Operation | Command |
|---|---|
| Stop | `docker compose stop` |
| Restart | `docker compose start` |
| Log | `docker compose logs -f` |
| Remove the containers | `docker compose down` |
| Remove the data too | `docker compose down -v` |

`down -v` deletes users and changes made in Keycloak, but **not** the CA:
the installed certificate remains valid and does not need to be imported
again.

---

## Troubleshooting

**Certificate not trusted in the browser**
Imported into the wrong store: it must be in *Trusted Root Certification
Authorities* for the **Local computer**, not the current user.

**The site does not open**
Check the line in the hosts file and verify that the containers are
running.

**502 error**
Keycloak is still starting up. Wait and refresh.

**Port 443 already in use**
Another service is using the port. Stop it, or change the `ports`
section of the `caddy` service in the `docker-compose.yml` file.

---

## Remove after evaluation

```
docker compose down -v
```

Then remove the certificate: `certlm.msc` → *Trusted Root Certification
Authorities* → *Certificates* → delete the **DEMO CA** entry.
Finally, remove the line added to the hosts file.
