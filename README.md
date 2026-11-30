# so-delaossa Mi servidor en producción

## Qué es
Servidor Ubuntu Server en máquina virtual administrado por SSH (`ssh srv`, reenvío `127.0.0.1:2222` → `22`) para el proyecto final de Infraestructura de Sistemas Operativos.

## Reconstruir desde cero
1. Instalación de Ubuntu Server en VirtualBox y acceso SSH con llaves.
2. Creación de grupo, usuario `beto` con `sudo` restringido, carpeta `/srv/proyecto` con SGID y ACL, y revisión de binarios SUID.
3. Configuración de límites de procesos y endurecimiento del sistema.
4. Servicio `estado` (`systemd`), firewall `ufw` y actualizaciones automáticas.
5. Discos, LVM (`datos`), `/etc/fstab` (`nodev,nosuid,noexec`), `respaldo.sh`, `respaldo.service` y `respaldo.timer`.
6. Instalación de Docker y ejecución de `scripts/contenedor.sh` (`estado-c`).

## Comprobar que funciona
- `sudo -l -U beto`
- `ls -ld /srv/proyecto`
- `sudo find / -xdev -perm -4000 -type f 2>/dev/null`
- `systemctl is-enabled estado` y `systemctl is-active estado`
- `systemd-analyze security estado --no-pager | tail -1`
- `systemctl show estado -p MemoryMax -p TasksMax`
- `sudo lvs datos` y `sudo vgs datos`
- `findmnt -no OPTIONS /srv/respaldos`
- `systemctl list-timers respaldo.timer --no-pager`
- `sudo docker exec estado-c id`
- `sudo docker stats --no-stream estado-c`
- `curl -s http://127.0.0.1:8081/ | head -3`

## SUID encontrados
- Revisar y listar aquí los binarios SUID fuera de `/usr/bin` y `/usr/lib` encontrados en la VM y su motivo.

## Hardening
Índice de Lynis: línea base `<pendiente/valor>` | final `<pendiente/valor>`.

### Cambio 1: <ID-SUGERENCIA>
Qué se cambió:
Por qué:
Cómo se comprobó:

### Cambio 2: <ID-SUGERENCIA>
Qué se cambió:
Por qué:
Cómo se comprobó:

### Cambio 3: <ID-SUGERENCIA>
Qué se cambió:
Por qué:
Cómo se comprobó:
