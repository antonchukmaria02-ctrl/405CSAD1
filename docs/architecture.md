# Архітектура AI-агента build-engineer

## Призначення

`build-engineer` автоматизує підготовку кросплатформного C++ проєкту: створює початкову структуру, налаштовує CMake, додає модульні тести з GoogleTest/CTest, готує скрипти складання та створює CI workflow для Windows, Linux і macOS. Агент також перевіряє результат і повідомляє про помилки, не приховуючи невдалі кроки.

## Навички

- **`project-scaffold`** — приймає параметри `language=C++` і `project_name=hello`; готує `src/main.cpp`, `src/add.h`, `src/add.cpp`, каталоги `tests/` і `docs/`, а також `README.md`, якщо його ще немає. Наявний файл з іншим вмістом зберігається, а розбіжність повідомляється.
- **`build-and-test`** — використовує `src/main.cpp`, `src/add.h` і `src/add.cpp` для налаштування CMake з C++17, бібліотеки `add_lib` і виконуваного файла `hello`; підключає GoogleTest, створює тест `BasicAddition`, реєструє його в CTest та готує `ci.sh` і `ci.bat`.
- **`github-actions`** — налаштовує `.github/workflows/ci.yml` для `push` і `pull_request` до `develop` та `master`. Workflow запускає відповідний скрипт збірки в матриці Windows, Linux і macOS та завантажує результат із `dist/`.

## Команди

Команди описані як prompt files у `.github/prompts/`:

| Команда | Призначення |
|---|---|
| `/git-init` | Перевіряє, що папка належить до Git-репозиторію, і створює або доповнює `.gitignore`, зберігаючи наявні правила. |
| `/create-project` | Виконує `project-scaffold` із параметрами `language=C++` і `project_name=hello`. |
| `/create-build` | Виконує `build-and-test` для налаштування збірки, тестів та скриптів складання. |
| `/create-actions` | Виконує `github-actions` для створення CI workflow. |
| `/check` | Перевіряє файли агента, навичок і проєкту, складання, тест `BasicAddition`, виконуваний файл, workflow та Git-виключення; формує звіт `PASSED` або `FAILED`. |
| `/init` | Координує повний процес у заданому порядку та запускає фінальну перевірку. |

## Потік даних між етапами

```text
project_name=hello
        ↓
src/main.cpp + src/add.h + src/add.cpp
        ↓
CMakeLists.txt + tests/test_basic.cpp
        ↓
ci.sh + ci.bat
        ↓
.github/workflows/ci.yml
```

1. **`project_name` → `src/`:** `/create-project` передає `language=C++` і `project_name=hello` навичці `project-scaffold`. Вона використовує назву `hello` для виконуваного проєкту та готує джерельні файли. `main.cpp` друкує `Hello, World!` і використовує `add`, оголошену в `add.h` та реалізовану в `add.cpp`.
2. **`src/` → `CMakeLists.txt`:** `/create-build` передає наявні `src/main.cpp`, `src/add.h` і `src/add.cpp` навичці `build-and-test`. CMake збирає `add_lib` і виконуваний файл `hello`, а також налаштовує GoogleTest/CTest для `tests/test_basic.cpp` і тесту `BasicAddition`.
3. **`CMakeLists.txt` → `ci.sh` та `ci.bat`:** ті самі CMake-цілі й тест використовуються скриптами збірки. `ci.sh` призначений для Linux і macOS, `ci.bat` — для Windows. Кожен скрипт налаштовує та збирає проєкт, запускає CTest і копіює виконуваний файл до `dist/`.
4. **Скрипти → `ci.yml`:** `/create-actions` налаштовує workflow так, щоб Linux і macOS запускали `ci.sh`, а Windows — `ci.bat`. Workflow не виконує CMake чи CTest окремо: їх запускають скрипти. Після успішного кроку збірки файл із `dist/` завантажується як артефакт.

## Координація та обробка помилок

`/init` читає та виконує інструкції prompt files у такій послідовності:

1. `/git-init`
2. `/create-project`
3. `/create-build`
4. `/create-actions`
5. `/check`

Після кожного кроку агент перевіряє його результат і лише тоді переходить далі. Якщо команда або перевірка завершується помилкою, агент зупиняється, називає крок, причину та потрібне виправлення. Невиконані наступні кроки не запускаються. Загальний успіх оголошується лише після того, як `/check` повернув `PASSED`; інакше підсумок — `FAILED`. Наприкінці `/init` показує таблицю статусу кроків і створених або змінених файлів.

Повторні запуски зберігають сумісні наявні файли й уникають дублювання правил `.gitignore`, конфігурацій CMake, кроків workflow та записів матриці.

## Типи файлів і розташування

| Тип | Роль | Каталог |
|---|---|---|
| Агент (`build-engineer.agent.md`) | Визначає роль, доступні інструменти, навички, команди, правила та порядок роботи агента. | `.github/agents/` |
| Навички (`SKILL.md`) | Містять спеціалізовані інструкції для каркаса проєкту, збірки й тестів та GitHub Actions. | `.github/skills/` |
| Команди (prompt files) | Описують окремі операції та їх послідовну координацію через `/init`. | `.github/prompts/` |
| Вихідні файли C++ | Містять точку входу й реалізацію функції `add`. | `src/` |
| Тестові файли | Містять модульні тести GoogleTest. | `tests/` |
| CMake і скрипти збірки | Налаштовують цілі проєкту, тести та платформне складання. | Корінь проєкту |
| CI workflow | Описує матрицю GitHub Actions і завантаження артефактів. | `.github/workflows/` |
| Документація | Описує архітектуру агента та проєкту. | `docs/` |

## Формати VS Code Copilot

Реалізація використовує три формати VS Code Copilot:

- **Custom agent** — файл агента `build-engineer.agent.md` у `.github/agents/`.
- **Agent skills** — навички `project-scaffold`, `build-and-test` і `github-actions`, кожна з яких описана у власному `SKILL.md` в `.github/skills/`.
- **Prompt files** — команди `/git-init`, `/create-project`, `/create-build`, `/create-actions`, `/check` і `/init` у `.github/prompts/`.
