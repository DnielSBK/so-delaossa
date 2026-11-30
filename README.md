# Servidor en producción — `so-delaossa`

- **Hostname:** `so-delaossa`
- **Sistema operativo:** Ubuntu Server 26.04 LTS
- **Usuario administrativo:** `daniel781`
- **Dirección IP:** `192.168.1.63`
- **Acceso remoto:** SSH (puerto 22)

## Estructura del repositorio

- `README.md`
- `scripts/contenedor.sh`
- `scripts/respaldo.sh`
- `configuraciones/estado.service`
- `configuraciones/respaldo.service`
- `configuraciones/respaldo.timer`
- `configuraciones/00-hardening.conf`
- `evidencias/lynis-baseline-report.dat`
- `evidencias/lynis-final-report.dat`

## Resumen de configuración y verificación

1. **Usuarios, grupos y permisos:**
   - Grupos `finanzas` (`elena`) y `auditoria` (`carla`), más usuario estándar `beto`.
   - Directorio `/srv/proyecto` con `root:finanzas`, modo `2770` (SGID) y ACL (`r-x`) para `auditoria` (efectiva y por defecto).
   - `sudo` restringido: `beto` solo puede ejecutar `/usr/bin/systemctl restart ssh` y el grupo `finanzas` `/usr/bin/journalctl -u ssh --no-pager`.
2. **Servicio `estado.service`:**
   - Servidor HTTP en `127.0.0.1:8080` sirviendo `/srv/estado/index.html` con `DynamicUser=true`, `MemoryMax=100M`, `TasksMax=20`, endurecimiento en `systemd` y nivel de exposición `1.8`.
3. **Almacenamiento LVM y respaldos:**
   - Volumen lógico `respaldos` en el grupo `datos` montado en `/srv/respaldos` (`ext4`) con `nodev,nosuid,noexec`.
   - Script `respaldo.sh` (`rsync -aAX`, enlaces `--link-dest` y rotación de 7 copias) programado diariamente a las `02:00 UTC` mediante `respaldo.timer`.
4. **Contenedor Docker (`estado-c`):**
   - Basado en `python:3.12-alpine` en `127.0.0.1:8081`, ejecutando como `65534:65534` (`nobody`), `--cap-drop ALL`, `--read-only`, `no-new-privileges`, `128m` de RAM, `0.50` CPU y `pids-limit=20`.
5. **Seguridad y auditoría Lynis:**
   - Endurecimiento SSH en `/etc/ssh/sshd_config.d/00-hardening.conf`, firewall `UFW` activo y auditoría con `lynis` (`hardening_index=66`).
