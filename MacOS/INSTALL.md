# Kurmanov AI — установка на macOS

Эта папка не синхронизируется с GitHub (см. `.gitignore` в корне) — она только для локальной раздачи готовых сборок.

**Важно:** у Kurmanov AI есть только консольная (Portable) версия для macOS. Полноценный GUI (`KurmanovAI/`) написан на WinForms и работает только на Windows. Нативный `.pkg`-установщик для macOS собирается инструментами `pkgbuild`/`productbuild`, которые есть только внутри самой macOS — с Windows их не собрать, поэтому здесь просто готовый автономный бинарник + скрипт установки.

## Установка

1. Выбери папку под свой процессор:
   - `osx-arm64/kurmanov` — Apple Silicon (M1/M2/M3/M4)
   - `osx-x64/kurmanov` — Intel Mac
2. Дай файлу права на выполнение и сними карантин Gatekeeper (macOS блокирует бинарники, скачанные не из App Store/подписанные разработчиком):
   ```bash
   chmod +x kurmanov
   xattr -d com.apple.quarantine kurmanov
   ./kurmanov
   ```

## Чтобы команда `kurmanov` работала из любого терминала

В этой же папке лежит `install-macos.sh` — запусти его:
```bash
chmod +x install-macos.sh
./install-macos.sh
```
Скрипт сам определит архитектуру (`osx-arm64`/`osx-x64`), опубликует `kurmanov` в `~/.local/share/kurmanov/`, снимет карантин и добавит папку в PATH через `~/.zshrc` (или `~/.bash_profile` для bash). Требует установленный **.NET 10 SDK** на машине сборки (публикует заново из исходников) — либо просто вручную скопируй уже готовый бинарник из `osx-arm64/`/`osx-x64/` в `~/.local/share/kurmanov/kurmanov` и пропиши PATH сам.

## Требования
- macOS 12+ (Monterey и новее)
- Ничего дополнительного — сборки standalone (self-contained), .NET Runtime внутри бинарника
- (опционально) [Ollama](https://ollama.com/download) — для локальной модели
