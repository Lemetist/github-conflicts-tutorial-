# Git Conflicts Tutorial - Учебник по разрешению Git конфликтов

Этот проект создан для обучения работе с git-конфликтами и их разрешению.

## 📚 Что вы узнаете

- Как возникают конфликты при слиянии (merge conflicts)
- Различные типы конфликтов
- Методы разрешения конфликтов
- Лучшие практики для предотвращения конфликтов

## 🚀 Типы конфликтов

### 1. Конфликты при слиянии (Merge Conflicts)
Возникают когда одна и та же строка была изменена в разных ветках.

### 2. Конфликты при ребейзе (Rebase Conflicts)
Возникают при попытке переместить коммиты на новую базу.

### 3. Конфликты удаления/изменения
Один разработчик удалил файл, другой его изменил.

### 4. Конфликты переименования
Файл был переименован в обеих ветках по-разному.

## 📝 Структура проекта

```
github-conflicts-tutorial/
├── README.md                    # Этот файл
├── examples/                    # Примеры файлов для конфликтов
│   ├── simple.txt              # Простой текстовый файл
│   ├── config.json             # JSON конфигурация
│   ├── app.py                  # Python код
│   └── index.html              # HTML файл
├── scripts/                     # Скрипты для демонстрации
│   ├── setup-merge-conflict.sh
│   ├── setup-rebase-conflict.sh
│   └── setup-delete-modify-conflict.sh
└── solutions/                   # Решения конфликтов
    └── SOLUTIONS.md
```

## 🔧 Начало работы

### Предварительные требования
- Git установлен на вашем компьютере
- Базовое понимание команд git (commit, branch, merge)

### Инициализация
```bash
# Перейдите в директорию проекта
cd github-conflicts-tutorial

# Инициализируйте git (если еще не инициализирован)
git init

# Создайте первый коммит
git add .
git commit -m "Initial commit"
```

## 📖 Упражнения

### Упражнение 1: Простой конфликт слияния

```bash
# Запустите скрипт для создания конфликта
bash scripts/setup-merge-conflict.sh
```

Этот скрипт создаст две ветки с конфликтующими изменениями.

### Упражнение 2: Конфликт при ребейзе

```bash
bash scripts/setup-rebase-conflict.sh
```

### Упражнение 3: Конфликт удаления/изменения

```bash
bash scripts/setup-delete-modify-conflict.sh
```

## 🛠️ Как разрешать конфликты

### Метод 1: Ручное разрешение

1. Откройте конфликтующий файл
2. Найдите маркеры конфликта:
   ```
   <<<<<<< HEAD
   ваши изменения
   =======
   входящие изменения
   >>>>>>> branch-name
   ```
3. Отредактируйте файл, оставив нужный код
4. Удалите маркеры конфликта
5. Добавьте файл: `git add <file>`
6. Завершите слияние: `git commit`

### Метод 2: Использование инструментов

```bash
# Использовать встроенный merge tool
git mergetool

# Или использовать VS Code
code <conflicted-file>
```

### Метод 3: Выбрать версию целиком

```bash
# Взять версию из текущей ветки
git checkout --ours <file>

# Взять версию из входящей ветки
git checkout --theirs <file>

# Затем добавить и закоммитить
git add <file>
git commit
```

## 📌 Лучшие практики

1. **Часто синхронизируйтесь с main веткой**
   ```bash
   git pull origin main --rebase
   ```

2. **Делайте небольшие, атомарные коммиты**
   - Легче разрешать конфликты в маленьких изменениях

3. **Используйте feature branches**
   - Изолируйте работу над функциями

4. **Общайтесь с командой**
   - Координируйте работу над одними файлами

5. **Используйте .gitattributes для merge стратегий**
   ```
   *.json merge=union
   ```

## 🔍 Полезные команды

```bash
# Посмотреть статус конфликта
git status

# Посмотреть конфликтующие файлы
git diff --name-only --diff-filter=U

# Отменить слияние
git merge --abort

# Отменить rebase
git rebase --abort

# Посмотреть историю коммитов
git log --oneline --graph --all

# Найти общего предка веток
git merge-base branch1 branch2
```

## 📚 Дополнительные ресурсы

- [Git Documentation - Resolving Conflicts](https://git-scm.com/book/en/v2/Git-Branching-Basic-Branching-and-Merging)
- [Atlassian Git Tutorial - Merge Conflicts](https://www.atlassian.com/git/tutorials/using-branches/merge-conflicts)
- [GitHub Docs - Resolving Merge Conflicts](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/addressing-merge-conflicts)

## 🤝 Вклад в проект

Если вы хотите добавить новые примеры или улучшить существующие, пожалуйста:
1. Создайте форк проекта
2. Создайте feature branch
3. Внесите изменения
4. Отправьте pull request

## 📄 Лицензия

Этот проект создан в образовательных целях и распространяется свободно.

---

**Удачи в изучении Git! 🎉**
