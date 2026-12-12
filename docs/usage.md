# Використання проєкту

## Запуск команд Copilot

1. Відкрийте Copilot Chat у VS Code.
2. У виборі типу сесії встановіть `Local`.
3. У списку агентів виберіть `build-engineer`.
4. Щоб виконати команду проєкту `/init`, відкрийте `.github/prompts/init.prompt.md` в редакторі та натисніть `Run Prompt` над вмістом файла. Ця кнопка запускає prompt, визначений у репозиторії, з командою `/init`.
5. Для окремої перевірки проєкту відкрийте `.github/prompts/check.prompt.md` і запустіть його через `Run Prompt`. Назва команди перевірки — `/check`.

## Збірка

Виконуйте команду з кореня репозиторію.

PowerShell у Windows:

```powershell
.\ci.bat
```

Linux або macOS:

```sh
./ci.sh
```

Скрипт налаштовує та збирає проєкт, запускає CTest і копіює програму до `dist/`.

## Запуск програми

Windows PowerShell:

```powershell
.\dist\hello.exe
```

Linux або macOS:

```sh
./dist/hello
```

## Окремий запуск тестів

З кореня репозиторію:

```sh
ctest --test-dir build -C Release --output-on-failure
```
