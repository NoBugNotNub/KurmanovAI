# Kurmanov AI — установка на Windows

Эта папка не синхронизируется с GitHub (см. `.gitignore` в корне) — она только для локальной раздачи готовых сборок.

## Вариант 1: полноценное GUI-приложение (рекомендуется)

Запусти `KurmanovAI_Setup.exe`:
- ставит приложение в `Program Files\Kurmanov AI`
- создаёт ярлык на рабочем столе и в меню "Пуск"
- добавляет команду `kurmanov` в PATH — можно запускать чат прямо из терминала (cmd/PowerShell)
- ставит деинсталлятор ("Пуск" → "Удалить Kurmanov AI")

Требует установленный **.NET 10 Desktop Runtime** (мастер установки сам не проверяет — если приложение не запустится, поставь рантайм: https://dotnet.microsoft.com/download).

## Вариант 2: только консоль (kurmanov Portable)

Два способа:

**А. Без установки** — просто скопируй `kurmanov-portable-standalone\kurmanov.exe` куда угодно и запусти. Полностью автономный exe (~36 МБ), не требует .NET Runtime — всё уже внутри.

**Б. С добавлением в PATH** (нужен установленный .NET 10 Runtime):
```powershell
.\install-portable.ps1
```
Опубликует `kurmanov.exe` в `%LocalAppData%\KurmanovAIPortable\` и пропишет эту папку в PATH пользователя. Открой новое окно терминала и набери `kurmanov`.

## Требования
- Windows 10/11 x64
- (опционально) [Ollama](https://ollama.com/download) — для локальной модели без интернета
