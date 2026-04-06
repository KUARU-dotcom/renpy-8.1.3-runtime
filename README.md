# Ren'Py 8.1.3 Runtime для PortMaster (ARM64)

Ren'Py 8.1.3 runtime for PortMaster (ARM64 / aarch64)

Этот репозиторий содержит готовый рантайм для запуска игр на движке Ren'Py 8.1.3 на портативных консолях под управлением PortMaster с архитектурой ARM64 (например, Р36S, RGB30, RK3326, Chromebook с Arch Linux ARM).

## Назначение / Purpose

Официального рантайма для Ren'Py 8.1.3 под ARM64 в PortMaster нет. Этот файл заполняет этот пробел и позволяет запускать игры без дополнительной настройки.

There is no official Ren'Py 8.1.3 ARM64 runtime for PortMaster. This file fills that gap and allows running games without additional setup.

## Установка / Installation

### Русский
1. Скачайте файл `renpy_8.1.3_aarch64.squashfs` из раздела Releases или корня репозитория.
2. Скопируйте его на SD-карту консоли в папку: `ports/libs/`

### English
1. Download `renpy_8.1.3_aarch64.squashfs` from Releases or the repository root.
2. Copy it to your console's SD card into: `ports/libs/`

## Использование в скрипте порта / Usage in port script

### Русский
В скрипте запуска игры (`.sh`) пропишите монтирование рантайма:

```bash
#!/bin/bash

controlfolder="/path/to/your/port/folder"
renpy_dir="$HOME/renpy"
runtime="renpy_8.1.3"

# Монтируем рантайм
$ESUDO mkdir -p "$renpy_dir"
$ESUDO umount "$renpy_dir" 2>/dev/null || true
$ESUDO mount "$controlfolder/libs/${runtime}.squashfs" "$renpy_dir"

# Добавляем в PATH
PATH="$renpy_dir:$PATH"

# Запускаем игру
$GPTOKEYB "$runtime" -c "./game.gptk" &
SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig" "$runtime" ./game/

# Размонтируем после завершения
$ESUDO umount "$renpy_dir"
```

### Проверка работоспособности
После монтирования рантайм должен отвечать на вызов:

```bash
$ renpy --help
```

---

### English
Add runtime mounting to your game's launch script (`.sh`):

```bash
#!/bin/bash

controlfolder="/path/to/your/port/folder"
renpy_dir="$HOME/renpy"
runtime="renpy_8.1.3"

# Mount runtime
$ESUDO mkdir -p "$renpy_dir"
$ESUDO umount "$renpy_dir" 2>/dev/null || true
$ESUDO mount "$controlfolder/libs/${runtime}.squashfs" "$renpy_dir"

# Add to PATH
PATH="$renpy_dir:$PATH"

# Launch game
$GPTOKEYB "$runtime" -c "./game.gptk" &
SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig" "$runtime" ./game/

# Unmount after exit
$ESUDO umount "$renpy_dir"
```

### Verification
After mounting, the runtime should respond to:

```bash
$ renpy --help
```

## Сборка из исходников / Build from source

### Русский
Рантайм собран из пакета:
- `python3-renpy_8.1.3+dfsg-1build2_arm64.deb`
- Источник: Ubuntu ports

**Контрольная сумма (MD5):** `34d5f5e22f009ad5cd108dc0d4f22807`

**Размер:** 1.8 МБ (скомпрессировано с помощью zstd)

### English
This runtime was built from:
- `python3-renpy_8.1.3+dfsg-1build2_arm64.deb`
- Source: Ubuntu ports

**MD5 Checksum:** `34d5f5e22f009ad5cd108dc0d4f22807`

**Size:** 1.8 MB (compressed with zstd)
