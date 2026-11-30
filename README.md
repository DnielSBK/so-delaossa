# so-delaossa Mi servidor en producción

## Qué es
Servidor Ubuntu Server en máquina virtual administrado por SSH (`ssh srv`, reenvío `127.0.0.1:2222` → `22`) para el proyecto final de Infraestructura de Sistemas Operativos[cite: 1, 6].

## Reconstruir desde cero
1. Instalación de Ubuntu Server en VirtualBox y acceso SSH con llaves[cite: 6].
2. Creación de grupo, usuario `beto` con `sudo` restringido, carpeta `/srv/proyecto` con SGID y ACL, y revisión de binarios SUID[cite: 3, 6].
3. Configuración de límites de procesos y endurecimiento del sistema[cite: 6].
4. Servicio `estado` (`systemd`), firewall `ufw` y actualizaciones automáticas[cite: 3, 6].
5. Discos, LVM (`datos`), `/etc/fstab` (`nodev,nosuid,noexec`), `respaldo.sh`, `respaldo.service` y `respaldo.timer`[cite: 3, 6].
6. Instalación de Docker y ejecución de `scripts/contenedor.sh` (`estado-c`)[cite: 3, 6].

## Comprobar que funciona
- `sudo -l -U beto`[cite: 2]
- `ls -ld /srv/proyecto`[cite: 2]
- `sudo find / -xdev -perm -4000 -type f 2>/dev/null`[cite: 2, 3]
- `systemctl is-enabled estado` y `systemctl is-active estado`[cite: 3]
- `systemd-analyze security estado --no-pager | tail -1`[cite: 3]
- `systemctl show estado -p MemoryMax -p TasksMax`[cite: 3]
- `sudo lvs datos` y `sudo vgs datos`[cite: 3]
- `findmnt -no OPTIONS /srv/respaldos`[cite: 3]
- `systemctl list-timers respaldo.timer --no-pager`[cite: 3]
- `sudo docker exec estado-c id`[cite: 3]
- `sudo docker stats --no-stream estado-c`[cite: 3]
- `curl -s http://127.0.0.1:8081/ | head -3`[cite: 3]

## SUID encontrados
- Revisar y listar aquí los binarios SUID fuera de `/usr/bin` y `/usr/lib` encontrados en la VM y su motivo[cite: 3, 6].

## Hardening
Índice de Lynis: línea base `<pendiente/valor>` | final `<pendiente/valor>`[cite: 4, 6].

### Cambio 1: <ID-SUGERENCIA>
Qué se cambió:
Por qué:
Cómo se comprobó:[cite: 4, 6]

### Cambio 2: <ID-SUGERENCIA>
Qué se cambió:
Por qué:
Cómo se comprobó:[cite: 4, 6]

### Cambio 3: <ID-SUGERENCIA>
Qué se cambió:
Por qué:
Cómo se comprobó:[cite: 4, 6]
