# Kurmanov AI — установка на Ubuntu/Debian

Эта папка не синхронизируется с GitHub (см. `.gitignore` в корне) — она только для локальной раздачи готовых сборок.

**Важно:** у Kurmanov AI есть только консольная (Portable) версия для Linux. Полноценный GUI (`KurmanovAI/`) написан на WinForms и работает только на Windows.

## Вариант 1: `.deb`-пакет (в разработке)

`kurmanov_<версия>_amd64.deb` появится здесь после сборки через WSL (нужен `dpkg-deb`, который есть в любом Ubuntu/Debian). Установка после появления файла:
```bash
sudo dpkg -i kurmanov_*_amd64.deb
```
Ставит бинарник в `/usr/bin/kurmanov` — команда `kurmanov` сразу доступна из любого терминала, без правки PATH.

## Вариант 2: готовый бинарник (доступно уже сейчас)

1. Выбери папку под архитектуру:
   - `linux-x64/kurmanov` — обычный ПК/сервер (x86_64)
   - `linux-arm64/kurmanov` — ARM-устройства (Raspberry Pi 4+, ARM-серверы)
2. Дай права на выполнение и запусти:
   ```bash
   chmod +x kurmanov
   ./kurmanov
   ```

## Чтобы команда `kurmanov` работала из любого терминала

В этой же папке лежит `install-linux.sh` — запусти его:
```bash
chmod +x install-linux.sh
./install-linux.sh
```
Скрипт определит архитектуру, опубликует `kurmanov` в `~/.local/share/kurmanov/` и добавит эту папку в PATH через `~/.bashrc` (или `~/.zshrc`). Требует установленный **.NET 10 SDK** на машине сборки (публикует заново из исходников). Либо просто вручную скопируй готовый бинарник из `linux-x64/`/`linux-arm64/` в `~/.local/share/kurmanov/kurmanov` и пропиши PATH сам — тогда SDK не нужен, эти сборки standalone (self-contained).

## Требования
- Ubuntu 20.04+ / Debian 11+ (или совместимые, glibc-based)
- Ничего дополнительного для standalone-бинарников — .NET Runtime уже внутри
- (опционально) [Ollama](https://ollama.com/download) — для локальной модели
