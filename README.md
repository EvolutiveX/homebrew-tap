# EvolutiveX: canal de Homebrew

Instala en macOS los productos de [EvolutiveX](https://github.com/EvolutiveX) con [Homebrew](https://brew.sh). Cada producto se actualiza aquí de forma automática al publicar una versión.

| Producto | Qué hace | Requisitos |
|---|---|---|
| [EvolutiveX Voice-InterConnector](https://github.com/EvolutiveX/Voice-InterConnector) | Voz con IA en español e inglés, 100 % en tu equipo: transcribe, traduce, clona voces y dobla en vivo | macOS 26 (Tahoe) o posterior en Apple Silicon |

## Instalar

```bash
brew install --cask evolutivex/tap/evolutivex-voice-interconnector
evolutivex-voice-interconnector setup
```

Homebrew comprueba la descarga y deja el comando listo para usar. Los modelos de voz no vienen incluidos: los descarga `setup` una sola vez y, a partir de ahí, todo funciona sin conexión.

## Actualizar y desinstalar

```bash
brew upgrade --cask evolutivex-voice-interconnector
brew uninstall --cask --zap evolutivex-voice-interconnector
```

`--zap` borra también los modelos descargados y los datos del programa.
