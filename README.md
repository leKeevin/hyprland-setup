# Hyprland Custom Setup

Este proyecto es un entorno personalizado de Hyprland diseñado para ser completamente reproducible, modular y fácil de mantener. Su objetivo es documentar y automatizar todo el proceso de configuración de un entorno de escritorio basado en Wayland, permitiendo replicarlo rápidamente en cualquier equipo.

## Objetivo

Crear un sistema de configuración portable que permita:

- Reproducir mi entorno de trabajo en minutos
- Mantener organizadas todas mis configuraciones
- Automatizar la instalación de paquetes y configuraciones
- Documentar decisiones técnicas y soluciones a problemas comunes

## Estructura del proyecto

El repositorio está organizado en módulos independientes:

- `packages/`  
  Listas de paquetes necesarios (pacman y AUR)

- `configs/`  
  Archivos de configuración organizados para ser enlazados a `~/.config`

- `scripts/setup/`  
  Scripts encargados de automatizar la instalación y configuración del entorno:
  - instalación de paquetes
  - configuración de archivos
  - temas y fuentes

- `scripts/utils/`  
  Herramientas auxiliares:
  - backup de configuraciones
  - restauración del entorno

- `assets/`  
  Recursos visuales:
  - wallpapers
  - fuentes
  - iconos

- `docs/`  
  Documentación del proyecto:
  - decisiones técnicas
  - pasos manuales
  - solución de errores

- `install.sh`  
  Script principal que orquesta todo el proceso de instalación

## Uso

Clonar el repositorio:

```bash
git clone https://github.com/Lekeevin/hyprland-setup.git
cd hyprland-setup