# 🧺 ARA 4065 · Planificador · Picnic y fiesta al aire libre

[![CI](https://github.com/allyxzs/ara4065/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4065/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4065/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4065/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4065/)

## Acerca de
Agente de celebración local-first y trilingüe para **Picnic y fiesta al aire libre** en el rol de **Planificador**. Planifica tareas, plazos, presupuesto y cuenta regresiva.

- 🧺 Lugar de la manta
- 🧺 Plan de sombra
- 🧺 Kit de juegos
- 🧺 Brindis del atardecer

## Captura
![ARA 4065 screenshot](docs/screenshot.png)

## Demostración
![ARA 4065 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas, sin rastreo y sin envío de invitaciones reales. Los nombres de invitados nunca salen del dispositivo. Es una herramienta educativa de planificación, no un servicio de reservas ni mensajería.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara4065.cr` with specs in `spec/ara4065_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
