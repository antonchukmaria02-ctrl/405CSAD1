---
name: github-actions
description: Застосовуй для створення або перевірки GitHub Actions CI для C++ проєкту на Windows, Linux і macOS.
---

# Навичка github-actions

## Вхід

- Файли збірки `ci.sh` і `ci.bat`.
- Наявний `.github/workflows/ci.yml`, якщо він існує.

Перед змінами перевір наявний workflow та файли збірки. Зберігай сумісні налаштування й уникай дублювання. У workflow не додавай секрети чи токени та не виводь їх.

## Вихід

Створений або оновлений `.github/workflows/ci.yml` для перевірки кросплатформного C++ проєкту відповідно до вимог нижче.

## Вимоги до workflow

- Запускай workflow на `push` і `pull_request` для гілок `develop` та `master`.
- Створи одну job зі стратегією матриці для `ubuntu-latest`, `windows-latest` і `macos-latest`; встанови `fail-fast: false`.
- Після checkout запускай на Linux і macOS лише скрипт збірки `./ci.sh` через `bash`, а на Windows — `ci.bat` через `cmd`.
- Не запускай команди `cmake` або `ctest` безпосередньо з кроків workflow: вони мають виконуватися всередині відповідних скриптів збірки.
- Завантажуй результат із `dist/` через `actions/upload-artifact@v4`:
  - назва: `hello-${{ matrix.os }}`
  - `if-no-files-found: error`
- Не додавай кроки, що потребують секретів або токенів.

## Перевірки

- Переконайся, що YAML синтаксично коректний. Якщо доступний, скористайся `actionlint`; інакше перевір через PyYAML.
- Переконайся, що матриця містить усі три платформи: `ubuntu-latest`, `windows-latest`, `macos-latest`, а `fail-fast` вимкнено.
- Переконайся, що тригер охоплює `push` і `pull_request` для `develop` та `master`.
- Переконайся, що кроки збірки викликають тільки `bash ./ci.sh` на Linux/macOS і `cmd` із `ci.bat` на Windows; команди CMake та CTest відсутні серед команд workflow.
- Переконайся, що артефакт завантажується з `dist/` через `actions/upload-artifact@v4`, має назву `hello-${{ matrix.os }}` і при відсутності файлів завершує job помилкою.
- Переконайся, що workflow не використовує секрети або токени.

## Приклад

Вхідні дані:

```text
Платформи: ubuntu-latest, windows-latest, macos-latest
Скрипти збірки: ci.sh, ci.bat
Каталог результатів: dist/
```

Очікуваний результат: `.github/workflows/ci.yml` запускає єдину матричну job для трьох платформ на `push` і `pull_request` до `develop` та `master`, запускає відповідний скрипт збірки й завантажує артефакт `hello-${{ matrix.os }}`. Відсутність файлів у `dist/` призводить до помилки.

## Типова помилка

Якщо `ci.sh` не має права на виконання в Git, запуск `./ci.sh` у Linux або macOS може завершитися помилкою доступу. Перевір і виправ Git-режим файла скрипту; не обходь проблему запуском окремих команд CMake чи CTest із workflow.
