# Ren'Py 8.1.3 Runtime для PortMaster (ARM64)

Ren'Py 8.1.3 runtime for PortMaster (ARM64 / aarch64)

Этот репозиторий содержит готовый рантайм для запуска игр на движке Ren'Py 8.1.3 на портативных консолях под управлением PortMaster с архитектурой ARM64 (например, Р36S, RGB30, RK3326, Chromebook с Arch Linux ARM).

## Назначение / Purpose

Официального рантайма для Ren'Py 8.1.3 под ARM64 в PortMaster нет. Этот файл заполняет этот пробел и позволяет запускать игры без дополнительной настройки.

There is no official Ren'Py 8.1.3 ARM64 runtime for PortMaster. This file fills that gap and allows running games without additional setup.

## Файлы / Files

### Основной рантайм (Recommended)
- **`renpy_8.1.3_aarch64_full.squashfs`** (47 MB)
  - Полный рантайм с исходным кодом Ren'Py 8.1.3
  - Скрипты `startRENPY` и `renpy.py`
  - Все необходимые модули для запуска (.so для ARM64)
  - Рекомендуется использовать этот файл

### Альтернативный минимальный рантайм (Legacy)
- **`renpy_8.1.3_aarch64.squashfs`** (1.8 MB)
  - Только скомпилированные модули
  - Требует системного Python 3 и скрипты в других местах
  - **Не работает на R36S**

## Установка / Installation

### Русский
1. Скачайте файл **`renpy_8.1.3_aarch64_full.squashfs`** из раздела Releases или корня репозитория.
2. Скопируйте его на SD-карту консоли в папку: `ports/libs/`
3. Переименуйте на `renpy_8.1.3_aarch64.squashfs` (если нужно совместимость с существующими скриптами)

**Для игры DDLC:**
```bash
# Используйте launcher скрипт ddlc_launcher.sh
# или создайте свой скрипт, следуя примерам ниже
```

### English
1. Download **`renpy_8.1.3_aarch64_full.squashfs`** from Releases or the repository root.
2. Copy it to your console's SD card into: `ports/libs/`
3. Rename to `renpy_8.1.3_aarch64.squashfs` (if needed for compatibility)

**For DDLC game:**
```bash
# Use the ddlc_launcher.sh script
# or create your own following examples below
```

## Использование в скрипте порта / Usage in port script

### Вариант 1: Прямой скрипт (Простой метод)
Создайте скрипт `start.sh` в папке порта:

```bash
#!/bin/bash
# Ren'Py 8.1.3 PortMaster game launcher

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
GAME_DIR="$SCRIPT_DIR/GAME_NAME"  # Replace with your game folder name
RUNTIME_DIR="$SCRIPT_DIR/runtimes/renpy_8.1.3"
LIBS_DIR="$SCRIPT_DIR/libs"

# Create runtime directory
mkdir -p "$RUNTIME_DIR"

# Unmount if already mounted
sudo umount "$RUNTIME_DIR" 2>/dev/null || true

# Mount the runtime
sudo mount -o loop,ro "$LIBS_DIR/renpy_8.1.3_aarch64.squashfs" "$RUNTIME_DIR"

# Set environment
export PYTHONPATH="$RUNTIME_DIR:$RUNTIME_DIR/lib/python3/dist-packages"
export RENPY_BASE="$RUNTIME_DIR"

# Launch game
"$RUNTIME_DIR/startRENPY" "$GAME_DIR"

# Cleanup
sudo umount "$RUNTIME_DIR" 2>/dev/null || true
```

### Вариант 2: С ControlMapper (для физических кнопок)
```bash
#!/bin/bash

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
GAME_DIR="$SCRIPT_DIR/game"
RUNTIME_DIR="$SCRIPT_DIR/runtimes/renpy_8.1.3"
LIBS_DIR="$SCRIPT_DIR/libs"

mkdir -p "$RUNTIME_DIR"
sudo umount "$RUNTIME_DIR" 2>/dev/null || true
sudo mount -o loop,ro "$LIBS_DIR/renpy_8.1.3_aarch64.squashfs" "$RUNTIME_DIR"

export PYTHONPATH="$RUNTIME_DIR:$RUNTIME_DIR/lib/python3/dist-packages"
export RENPY_BASE="$RUNTIME_DIR"
export SDL_GAMECONTROLLERCONFIG="${sdl_controllerconfig}"

# Optional: Use control mapper for key bindings
$GPTOKEYB "renpy" &

"$RUNTIME_DIR/startRENPY" "$GAME_DIR"

sudo umount "$RUNTIME_DIR" 2>/dev/null || true
```

### English Version
Create `start.sh` in your port directory:

```bash
#!/bin/bash
# Ren'Py 8.1.3 PortMaster game launcher

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
GAME_DIR="$SCRIPT_DIR/game"  # Adjust path to your game
RUNTIME_DIR="$SCRIPT_DIR/runtimes/renpy_8.1.3"
LIBS_DIR="$SCRIPT_DIR/libs"

mkdir -p "$RUNTIME_DIR"
sudo umount "$RUNTIME_DIR" 2>/dev/null || true
sudo mount -o loop,ro "$LIBS_DIR/renpy_8.1.3_aarch64.squashfs" "$RUNTIME_DIR"

export PYTHONPATH="$RUNTIME_DIR:$RUNTIME_DIR/lib/python3/dist-packages"
export RENPY_BASE="$RUNTIME_DIR"

"$RUNTIME_DIR/startRENPY" "$GAME_DIR"

sudo umount "$RUNTIME_DIR" 2>/dev/null || true
```

## Проверка работоспособности / Verification

После монтирования рантайм должен отвечать на вызов:

```bash
# Inside the mounted runtime directory
$RUNTIME_DIR/startRENPY --version
```

## Структура squashfs / Squashfs Structure

```
renpy_8.1.3_aarch64.squashfs
└── renpy/                          # Full Ren'Py source code
├── startRENPY                       # Launch script for PortMaster
├── renpy.py                         # Main entry point
├── lib/
│   ├── py3-linux-x86_64/            # For other platforms (not used on ARM64)
│   ├── python3/dist-packages/       # ARM64 compiled modules (.so files)
│   │   ├── _renpy.cpython...so
│   │   ├── _renpybidi.cpython...so
│   │   ├── _renpytfd.cpython...so
│   │   └── renpy/                   # Compiled renpy submodules
│   └── ...
└── ...
```

## Сборка из исходников / Build from source

### Русский
Рантайм был собран из следующих источников:

1. **Исходный код Ren'Py 8.1.3:**
   - `renpy-8.1.3-sdk.tar.bz2` (129 MB)
   - Источник: https://www.renpy.org/dl/8.1.3/renpy-8.1.3-sdk.tar.bz2

2. **Скомпилированные модули для ARM64:**
   - `python3-renpy_8.1.3+dfsg-1build2_arm64.deb`
   - Источник: Ubuntu ports (http://ports.ubuntu.com)
   - Архитектура: aarch64 (ARM64)
   - Python 3.12 (cpython-312-aarch64-linux-gnu.so)

3. **Параметры сжатия squashfs:**
   - Алгоритм: zstd (уровень 22 - максимум)
   - Размер блока: 1 MiB
   - Компрессия метаданных: включена
   - Итоговый размер: 47 MB (из 149 MB исходных)

### English
This runtime was built from:

1. **Ren'Py 8.1.3 source code:**
   - `renpy-8.1.3-sdk.tar.bz2` (129 MB)
   - Source: https://www.renpy.org/dl/8.1.3/renpy-8.1.3-sdk.tar.bz2

2. **ARM64 compiled modules:**
   - `python3-renpy_8.1.3+dfsg-1build2_arm64.deb`
   - Source: Ubuntu ports
   - Architecture: aarch64 (ARM64)
   - Python 3.12 (cpython-312-aarch64-linux-gnu.so)

3. **Squashfs compression settings:**
   - Algorithm: zstd (level 22 - maximum)
   - Block size: 1 MiB
   - Metadata compression: enabled
   - Final size: 47 MB (from 149 MB original)

## Лицензия / License

Ren'Py лицензирован под [Ren'Py License](https://www.renpy.org/ren%27py-license)

Это собрание предоставляется в образовательных целях для портирования игр на мобильные консоли.

---

**Версия рантайма: 8.1.3**
**Дата сборки: 2026-04-06**
**Архитектура: aarch64 (ARM64)**
