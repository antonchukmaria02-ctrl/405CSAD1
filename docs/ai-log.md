# Журнал запитів

1.

~~~~text
Виконую лабораторну роботу №1 з АПКС, варіант 1. У репозиторії 405CSAD1 потрібно підготувати AI-агента для VS Code Copilot. Він має створювати кросплатформний C++ проєкт Hello World із CMake, тестами GoogleTest/CTest та CI через GitHub Actions для Windows, Linux і macOS.

Зараз на цьому етапі створюємо лише інструкції агента: manifest, skills, prompts-команди та документацію.

Поки не створюй src/, tests/, CMakeLists.txt, ci.yml, ci.sh або ci.bat. Ці файли агент згенерує пізніше в гілці feature.

Створюй файли по одному, коли я попрошу. Інструкції пиши українською, назви файлів і команд — англійською.
~~~~

2.

~~~~text
Перший файл — .github/agents/build-engineer.agent.md. Дочекайся наступного повідомлення з повними вимогами.
~~~~

3.

~~~~text
Створи файл .github/agents/build-engineer.agent.md з YAML frontmatter, що містить description і tools.

У файлі опиши:

1. Роль агента — build engineer для проєктів C++ із CMake.
2. Завдання агента — створення каркаса проєкту, налаштування складання, юніт-тестів і CI.
3. Доступні skills — project-scaffold, build-and-test, github-actions. Для кожного вкажи шлях.
4. Доступні команди — git-init, create-project, create-build, create-actions, check, init. Коротко поясни призначення кожної.
5. Правила роботи з файлами — перевіряти наявні файли перед змінами, уникати дублювання при повторному запуску та наприкінці показувати diff або список змін.
6. Заборонені дії — видалення файлів, git push --force, переписування історії Git, зміна захисту гілок, робота з токенами або секретами та публікація даних.
7. Порядок роботи агента.
8. Критерії успіху — створено виконуваний файл hello, тест BasicAddition проходить, CI охоплює Windows, Linux і macOS та запускає збірку тільки через ci.sh або ci.bat, каталоги build/ і dist/ не відстежуються Git, а check завершується без помилок.
9. Дії при помилці — зупинитися, показати причину й повідомити, на якому кроці виникла проблема.
~~~~

4.

~~~~text
Створи файл .github/skills/project-scaffold/SKILL.md. У YAML frontmatter вкажи name: project-scaffold і коротко опиши в description, коли застосовувати цю навичку.

Вхідні параметри: language=C++, project_name=hello.

Опиши, що під час запуску навичка має підготувати:
- src/main.cpp, який друкує «Hello, World!» і використовує функцію add;
- src/add.h і src/add.cpp з функцією int add(int, int);
- каталоги tests/ і docs/;
- README, якщо його ще немає.

Якщо потрібний файл уже існує й має інший вміст, збережи його та повідом про розбіжність.

До перевірок додай наявність src/main.cpp і команди запуску після збірки: ./build/hello або build\Release\hello.exe на Windows. Наведи приклад вхідних параметрів та очікуваного результату. Як типову помилку опиши ситуацію, коли файл уже існує з іншим вмістом.

На цьому кроці створи тільки SKILL.md. Вихідний код згенерує агент пізніше.
~~~~

5.

~~~~text
Створи файл .github/skills/build-and-test/SKILL.md. У YAML frontmatter вкажи name: build-and-test і коротко поясни в description, коли застосовувати цю навичку.

Вхідні файли: src/add.h, src/add.cpp і src/main.cpp.

Опиши, що під час запуску навичка має підготувати:
- CMakeLists.txt із мінімальною версією CMake 3.14, стандартом C++17, бібліотекою add_lib і виконуваним файлом hello. Підключи GoogleTest через FetchContent і зареєструй тести через enable_testing() та gtest_discover_tests().
- tests/test_basic.cpp із тестом BasicAddition.
- ci.sh для Linux і macOS та ci.bat для Windows. Обидва скрипти мають налаштувати збірку, зібрати проєкт, запустити CTest і скопіювати виконуваний файл у dist/.

Для ci.sh передбач set -euo pipefail і право на виконання в Git. Для ci.bat опиши перевірку коду повернення після кожної команди та завершення з ненульовим кодом у разі помилки.

Додай перевірки: CMake успішно налаштовує та збирає проєкт, CTest запускає BasicAddition, а у dist/ з’являється виконуваний файл. Опиши типові проблеми: відсутній компілятор або файл збірки лежить у build/Release на Windows чи в build/ на Linux і macOS.

Наведи приклад вхідних даних і результату. Зазнач, що повторний запуск не має дублювати блоки в CMakeLists.txt.

Зараз створи тільки SKILL.md. Файли збірки й тести агент згенерує пізніше.
~~~~

6.

~~~~text
Створи файл .github/skills/github-actions/SKILL.md. У YAML frontmatter вкажи name: github-actions і коротко опиши в description, коли застосовувати цю навичку.

Опиши, як під час запуску навичка має створити .github/workflows/ci.yml:

- Workflow запускається на push і pull_request для гілок develop та master.
- Одна job використовує матрицю ubuntu-latest, windows-latest і macos-latest з fail-fast: false.
- Після checkout на Linux і macOS запускається ./ci.sh через bash, а на Windows — ci.bat через cmd. Команди cmake і ctest виконуються всередині скриптів збірки.
- Результат із dist/ завантажується через actions/upload-artifact@v4. Назва артефакту — hello-${{ matrix.os }}, параметр if-no-files-found — error.
- Workflow не потребує секретів або токенів.

Додай перевірки: YAML коректний, у матриці є всі три ОС, а кроки збірки викликають лише відповідні скрипти. Для перевірки YAML запропонуй actionlint або PyYAML, якщо один із них доступний. Як типову помилку опиши відсутність права на виконання ci.sh. Наведи приклад входу та очікуваного результату.

Зараз створи тільки SKILL.md. Workflow агент згенерує пізніше.
~~~~

7.

~~~~text
Створи файл .github/prompts/git-init.prompt.md. У YAML frontmatter додай description і вкажи agent: build-engineer.

Поділи інструкцію на розділи: Передумови, Дії, Очікувані файли, Команди перевірки, Повідомлення про помилку та Ідемпотентність.

Опиши, що під час запуску команда /git-init має:
1. Перевірити через git rev-parse, чи поточна папка є частиною Git-репозиторію. Якщо перевірка не пройшла, зупинитися й пояснити причину.
2. Створити .gitignore або додати до нього лише відсутні рядки:
   build/
   dist/
   out/
   .vs/
   *.exe
   *.obj
   *.o
   CMakeCache.txt
   CMakeFiles/
   .env
   *.pem
   *.key
3. Показати результат git status.

Збережи наявні правила в .gitignore. Повторний запуск не має додавати дублікати. Видалення файлів заборонене.

На цьому кроці створи тільки git-init.prompt.md. Сама команда виконається пізніше.
~~~~

8.

~~~~text
Створи файл .github/prompts/create-project.prompt.md. У YAML frontmatter додай description і вкажи agent: build-engineer.

Опиши команду /create-project у таких розділах:

- Передумови. Поточна папка має бути частиною Git-репозиторію.
- Дії. Виконай інструкції з .github/skills/project-scaffold/SKILL.md із параметрами language=C++ і project_name=hello.
- Очікувані файли. Після запуску команди мають з’явитися src/main.cpp, src/add.h і src/add.cpp.
- Команди перевірки. Перевір, що src/main.cpp існує.
- Повідомлення про помилку. Якщо бракує передумови або навичка не виконалася, повідом причину й зупинись.
- Ідемпотентність. Під час повторного запуску збережи наявні файли та повідом про розбіжності у вмісті.

Зараз створи тільки create-project.prompt.md. Команду /create-project виконає агент пізніше.
~~~~

9.

~~~~text
Створи файл .github/prompts/create-build.prompt.md. У YAML frontmatter додай description і вкажи agent: build-engineer.

Опиши команду /create-build у таких розділах:

- Передумови. Перевір наявність src/main.cpp, src/add.h і src/add.cpp.
- Дії. Виконай інструкції з .github/skills/build-and-test/SKILL.md.
- Очікувані файли. Після запуску команди мають з’явитися CMakeLists.txt, tests/test_basic.cpp, ci.sh і ci.bat.
- Команди перевірки. Перевір наявність очікуваних файлів, складання проєкту через CMake і запуск тесту BasicAddition через CTest.
- Повідомлення про помилку. Якщо бракує вхідного файла або перевірка завершується помилкою, вкажи конкретний файл чи крок і зупинись.
- Ідемпотентність. Під час повторного запуску збережи наявні файли й уникай дублювання налаштувань.

Зараз створи тільки create-build.prompt.md. Файли збірки й тестів агент згенерує пізніше.
~~~~

10.

~~~~text
Створи файл .github/prompts/create-actions.prompt.md. У YAML frontmatter додай description і вкажи agent: build-engineer.

Опиши команду /create-actions у таких розділах:

- Передумови. Перевір, чи є в корені проєкту ci.sh і ci.bat.
- Дії. Виконай інструкції з .github/skills/github-actions/SKILL.md.
- Очікувані файли. Результат запуску — .github/workflows/ci.yml.
- Команди перевірки. Перевір коректність YAML, наявність ubuntu-latest, windows-latest і macos-latest у матриці та виклик відповідного скрипта ci.sh або ci.bat у кроках збірки.
- Повідомлення про помилку. Якщо бракує скрипта або workflow не проходить перевірку, вкажи причину й зупинись.
- Ідемпотентність. Якщо workflow вже існує, перевір його перед змінами. Повторний запуск не має дублювати кроки чи записи в матриці.

Зараз створи тільки create-actions.prompt.md. Workflow ci.yml агент згенерує пізніше.
~~~~

11.

~~~~text
Створи файл .github/prompts/check.prompt.md. У YAML frontmatter додай description і вкажи agent: build-engineer.

Опиши команду /check. Вона перевіряє проєкт і формує звіт. Під час перевірки дозволено створювати тимчасові файли в build/. Файли проєкту мають залишатися без змін.

Додай такі перевірки:

1. Є .github/agents/build-engineer.agent.md і всі три файли SKILL.md.
2. У кожному SKILL.md є розділи «Вхід», «Вихід» і «Перевірки».
3. Є src/main.cpp, src/add.h, src/add.cpp, tests/test_basic.cpp, CMakeLists.txt, ci.sh і ci.bat.
4. Успішно виконуються cmake -S . -B build і cmake --build build --config Release.
5. Команда ctest --test-dir build -C Release --output-on-failure запускає тест BasicAddition, і він проходить.
6. Після збірки існує виконуваний файл hello або hello.exe.
7. Файл .github/workflows/ci.yml є коректним YAML, містить ubuntu-latest, windows-latest і macos-latest, а кроки run запускають лише ci.sh або ci.bat.
8. У виводі git ls-files немає файлів із build/ і dist/, а також .env, *.key і *.pem.
9. У .gitignore є правила для build/ і dist/.

Покажи результати в таблиці з колонками «Перевірка», «Статус PASS/FAIL» і «Коментар». Якщо хоча б одна перевірка має FAIL, вкажи причину та підсумок FAILED. Якщо всі перевірки пройшли, виведи PASSED.

Додай розділи «Передумови» та «Повідомлення про помилку». Зараз створи тільки check.prompt.md. Саму перевірку запустимо пізніше.
~~~~

12.

~~~~text
Створи файл .github/prompts/init.prompt.md. У YAML frontmatter додай description і вкажи agent: build-engineer.

Опиши /init як команду, що керує створенням і перевіркою проєкту. Під час запуску вона має прочитати й виконати інструкції з таких файлів саме в цьому порядку:

1. .github/prompts/git-init.prompt.md
2. .github/prompts/create-project.prompt.md
3. .github/prompts/create-build.prompt.md
4. .github/prompts/create-actions.prompt.md
5. .github/prompts/check.prompt.md

Після кожного кроку перевір результат. Якщо виникла помилка, зупини виконання, вкажи крок, причину й те, що потрібно виправити. Оголошуй успіх лише після статусу PASSED від check.

Повторний запуск має зберігати наявні файли й уникати дублювання. Наприкінці покажи таблицю з колонками «Крок», «Статус» і «Створені або змінені файли».

Додай розділи «Передумови», «Очікувані файли» та «Повідомлення про помилку».

Зараз створи тільки init.prompt.md. Команду /init запустимо пізніше в гілці feature/hello-world.
~~~~

13.

~~~~text
Онови наявний README.md у репозиторії 405CSAD1. Збережи його заголовок, дані студентки (Антончук Марія, КІ-405, варіант 1) і короткий опис проєкту.

Зазнач технології варіанта: C++, CMake та GoogleTest/CTest.

Онови розділ «Запуск агента». Опиши послідовність дій: відкрити папку проєкту у VS Code, відкрити Copilot Chat, вибрати агента build-engineer і виконати /init у гілці feature/hello-world. Для окремої перевірки вкажи команду /check.

Додай список команд із коротким описом кожної: /git-init, /create-project, /create-build, /create-actions, /check і /init.

На цьому кроці онови тільки README.md.
~~~~

14.

~~~~text
Створи файл docs/architecture.md. Опиши архітектуру агента build-engineer на основі файлів, які вже є в репозиторії.

1. Поясни, які етапи підготовки C++-проєкту автоматизує агент.
2. Опиши призначення трьох навичок: project-scaffold, build-and-test і github-actions.
3. Переліч доступні команди й коротко поясни, що робить кожна.
4. Покажи, як результат одного етапу використовується на наступному: project_name → src/ → CMakeLists.txt → ci.sh та ci.bat → ci.yml. Поясни, що саме передається або використовується на кожному кроці.
5. Опиши, як /init перевіряє результат кожного кроку, зупиняється при помилці та повідомляє її причину.
6. Додай таблицю з роллю кожного типу файлів і відповідним каталогом: агент — .github/agents/, навички — .github/skills/, команди — .github/prompts/.
7. Зазнач, що для реалізації використано формати VS Code Copilot: custom agents, agent skills і prompt files.

На цьому кроці створи тільки docs/architecture.md.
~~~~

15.

~~~~text
Follow instructions in #prompt:init.prompt.md
~~~~

16.

~~~~text
Я відкрила VS Code з x64 Native Tools Command Prompt. Прочитай і виконай інструкції з .github/prompts/init.prompt.md у гілці feature/hello-world. Використай уже створені файли та повтори перевірку збірки. Відповідай українською.
~~~~

17.

~~~~text
У фінальному /check перевірка №2 дала FAIL: у трьох SKILL.md відсутні точні заголовки «Вхід» і «Вихід».

У файлах .github/skills/project-scaffold/SKILL.md, .github/skills/build-and-test/SKILL.md і .github/skills/github-actions/SKILL.md оформи наявний опис входів і результатів під заголовками «## Вхід» та «## Вихід». Збережи розділи «Перевірки» й решту вимог.

У навичці build-and-test також зафіксуй уже перевірене виправлення для GoogleTest під MSVC: рекомендоване налаштування спільного CRT має застосовуватися під час генерації CMakeLists.txt, до підключення GoogleTest. Звірся з правкою, яка вже спрацювала в поточному CMakeLists.txt.

Зміни тільки ці три SKILL.md. Потім прочитай і виконай .github/prompts/check.prompt.md та покажи підсумкову таблицю PASS/FAIL. Відповідай українською.
~~~~

18.

~~~~text
Створи docs/usage.md з інструкцією запуску проєкту.

Опиши, як у VS Code відкрити Copilot Chat, вибрати сесію Local і агента build-engineer, запустити init.prompt.md та check.prompt.md. Вкажи назви команд /init і /check. Для /init покажи перевірений спосіб запуску через кнопку Run Prompt у файлі, щоб використати команду проєкту.

Додай точні команди локальної збірки: .\ci.bat у PowerShell на Windows і ./ci.sh на Linux та macOS.

Покажи запуск програми: .\dist\hello.exe на Windows або ./dist/hello на Linux та macOS. Для окремого запуску тестів вкажи ctest --test-dir build -C Release --output-on-failure.

Зміни тільки docs/usage.md. Відповідай українською.
~~~~

## Помилки та виправлення

- **CMake, CTest і MSVC не були доступні в терміналі.** Відкриття VS Code з x64 Native Tools Command Prompt додало їх до середовища; `Get-Command` підтвердив доступність, після чого конфігурація та збірка пройшли.
- **Несумісні налаштування CRT у GoogleTest під MSVC.** Лінкер повідомив про конфлікт `MT_StaticRelease` і `MD_DynamicRelease`. Додавання `set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)` перед підключенням GoogleTest усунуло помилку; Release-збірка й тест пройшли.
- **У навичках бракувало заголовків «Вхід» і «Вихід».** Їх додали до трьох `SKILL.md`, зберігши розділи «Перевірки»; повторний `/check` завершився успішно.

Фінальний результат: усі 10 перевірок `/check` мають статус PASS, `BasicAddition.AddsTwoIntegers` пройшов.
