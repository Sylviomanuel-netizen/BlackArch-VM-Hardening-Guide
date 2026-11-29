# BlackArch VM Hardening Guide

**BLACKARCH OPS | Investigación y defensa**

<p align="center">
  <img alt="BlackArch" src="https://img.shields.io/badge/BlackArch-101015?style=for-the-badge&amp;logo=archlinux&amp;logoColor=E82127">
  <img alt="Arch Linux" src="https://img.shields.io/badge/Arch_Linux-101015?style=for-the-badge&amp;logo=archlinux&amp;logoColor=E82127">
  <img alt="Virtual Machine" src="https://img.shields.io/badge/Virtual_Machine-101015?style=for-the-badge&amp;logoColor=E82127&amp;logo=data:image/svg%2Bxml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCIgd2lkdGg9IjI0IiBoZWlnaHQ9IjI0IiBmaWxsPSJub25lIiBzdHJva2U9IiNFODIxMjciIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIj48cGF0aCBkPSJtMTIgMiAxMCA2djlsLTEwIDUtMTAtNVY4em0wIDExdjlNMiA4bDEwIDUgMTAtNSIvPjwvc3ZnPg%3D%3D">
  <img alt="Hardening" src="https://img.shields.io/badge/Hardening-101015?style=for-the-badge&amp;logoColor=E82127&amp;logo=data:image/svg%2Bxml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCIgd2lkdGg9IjI0IiBoZWlnaHQ9IjI0IiBmaWxsPSJub25lIiBzdHJva2U9IiNFODIxMjciIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIj48cGF0aCBkPSJNMTIgMmw5IDR2NmMwIDUtNCA4LTkgMTAtNS0yLTktNS05LTEwVjZ6TTggMTJsMyAzIDUtNiIvPjwvc3ZnPg%3D%3D">
  <img alt="Read--Only Audit" src="https://img.shields.io/badge/Read--Only_Audit-101015?style=for-the-badge&amp;logoColor=E82127&amp;logo=data:image/svg%2Bxml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCIgd2lkdGg9IjI0IiBoZWlnaHQ9IjI0IiBmaWxsPSJub25lIiBzdHJva2U9IiNFODIxMjciIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIj48cmVjdCB4PSI0IiB5PSIzIiB3aWR0aD0iMTYiIGhlaWdodD0iMTgiIHJ4PSIyIi8%2BPHBhdGggZD0ibTggMTIgMyAzIDUtNk04IDZoOCIvPjwvc3ZnPg%3D%3D">
</p>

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
