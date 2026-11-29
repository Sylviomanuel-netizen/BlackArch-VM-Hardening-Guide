# BlackArch VM Hardening Guide

**BLACKARCH OPS | Investigación y defensa**

[English](README.md)

Guía reproducible para preparar, evaluar y reforzar una **máquina virtual BlackArch Linux dedicada a laboratorio**. Este repositorio no documenta ni modifica el sistema anfitrión de producción.

## Alcance

- Aislamiento de red y límites de recursos de la VM.
- Puntos de recuperación y comprobación de restauración.
- Revisión de servicios, paquetes, cuentas, permisos y controles del kernel.
- Auditoría de AppArmor, auditd, firewall y registros cuando estén disponibles.
- Validación posterior y registro de evidencia sin datos sensibles.

**Estado:** guía de referencia; los resultados específicos del laboratorio aún no se han publicado ni verificado.

## Secuencia recomendada

| Fase | Objetivo | Riesgo |
| --- | --- | --- |
| 00 | Inventario y delimitación de la VM | Solo lectura |
| 01 | Snapshot externo y plan de restauración | Acción del hipervisor; requiere autorización |
| 02 | Comprobación de red y exposición | Solo lectura |
| 03 | Auditoría de servicios y controles | Solo lectura |
| 04 | Propuesta de cambios mínimos | Sin ejecución automática |
| 05 | Pruebas de funcionalidad y reversión | Requiere autorización específica |

## Verificación inicial sin cambios

Dentro de la **VM de laboratorio**, revisar primero [el script de auditoría](scripts/vm-audit-readonly.sh). Después:

```bash
bash scripts/vm-audit-readonly.sh
```

El script no usa sudo, no instala paquetes, no reinicia servicios y no cambia la configuración. Los resultados pueden contener nombres de host, direcciones IP o rutas: **revísalos antes de compartirlos**.

## Política de red

Preferir una red interna aislada para las pruebas. NAT, puente y host-only **no son equivalentes** y sus garantías dependen del hipervisor. No conectar la VM a redes de terceros ni ejecutar tráfico de pruebas fuera del laboratorio sin autorización.

## Cambios y reversión

Antes de cualquier ajuste: identificar el recurso, comprobar dependencias, guardar un snapshot consistente, validar su restauración, anotar el valor original y definir una prueba de aceptación. No modificar reglas de firewall, DNS, VPN, rutas, servicios o parámetros de seguridad del anfitrión como parte de esta guía.

## Evidencia

Usar [plantilla de comprobación](docs/CHECKLIST.md) y [registro de cambios](docs/CHANGE_RECORD_TEMPLATE.md). Nunca publicar secretos, claves privadas, tokens, identificadores personales ni direcciones internas sin revisión.

**BLACKARCH OPS | Observar. Verificar. Preservar.**

> Proyecto independiente, sin afiliación ni respaldo oficial de BlackArch o Arch Linux.
