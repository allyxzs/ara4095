# 📸 ARA 4095 · Planificador · Recuerdos de celebración

[![CI](https://github.com/allyxzs/ara4095/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4095/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4095/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4095/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4095/)

## Acerca de
Agente de celebración local-first y trilingüe para **Recuerdos de celebración** en el rol de **Planificador**. Planifica tareas, plazos, presupuesto y cuenta regresiva.

- 📸 Frasco de recuerdos
- 📸 Álbum de fotos
- 📸 Notas de voz
- 📸 Resumen del año

## Captura
![ARA 4095 screenshot](docs/screenshot.png)

## Demostración
![ARA 4095 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas, sin rastreo y sin envío de invitaciones reales. Los nombres de invitados nunca salen del dispositivo. Es una herramienta educativa de planificación, no un servicio de reservas ni mensajería.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara4095.cr` with specs in `spec/ara4095_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
