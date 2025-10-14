# Быстрый старт

Этот файл поможет вам быстро начать работу с проектом.

## 1. Проверка установки Git

```bash
git --version
```

## 2. Структура проекта

После клонирования у вас будет следующая структура:

```
github-conflicts-tutorial/
├── README.md                           # Основная документация
├── QUICKSTART.md                       # Этот файл
├── .gitignore                          # Игнорируемые файлы
├── examples/                           # Файлы для демонстрации
│   ├── simple.txt                      # Простой текстовый файл
│   ├── config.json                     # JSON конфигурация
│   ├── app.py                          # Python скрипт
│   ├── calculator.js                   # JavaScript модуль
│   └── index.html                      # HTML страница
├── scripts/                            # Скрипты автоматизации
│   ├── setup-merge-conflict.sh         # Создает merge конфликт
│   ├── setup-rebase-conflict.sh        # Создает rebase конфликт
│   ├── setup-delete-modify-conflict.sh # Создает delete/modify конфликт
│   └── setup-rename-conflict.sh        # Создает rename конфликт
└── solutions/                          # Решения и примеры
    └── SOLUTIONS.md                    # Подробные решения
```

## 3. Первые шаги

### Упражнение 1: Простой конфликт слияния (5 мин)

```bash
# Запустите скрипт
bash scripts/setup-merge-conflict.sh

# Попробуйте слить ветки
git merge feature-1

# Откройте конфликтующий файл
code examples/simple.txt

# Разрешите конфликт и завершите слияние
git add examples/simple.txt
git commit -m "Разрешён конфликт слияния"
```

### Упражнение 2: Конфликт при rebase (7 мин)

```bash
# Запустите скрипт
bash scripts/setup-rebase-conflict.sh

# Попробуйте сделать rebase
git rebase main

# Разрешите конфликт
code examples/config.json

# Продолжите rebase
git add examples/config.json
git rebase --continue
```

### Упражнение 3: Конфликт удаления/изменения (5 мин)

```bash
# Запустите скрипт
bash scripts/setup-delete-modify-conflict.sh

# Попробуйте слить
git merge delete-file

# Решите: оставить или удалить файл
# Вариант 1: Оставить
git add examples/to-delete.txt
git commit

# Вариант 2: Удалить
git rm examples/to-delete.txt
git commit
```

### Упражнение 4: Конфликт переименования (5 мин)

```bash
# Запустите скрипт
bash scripts/setup-rename-conflict.sh

# Попробуйте слить
git merge rename-to-greetings

# Выберите нужное имя файла
git status
git add .
git commit
```

## 4. Полезные команды

### Посмотреть текущее состояние
```bash
git status
git log --oneline --graph --all
```

### Отменить операцию
```bash
git merge --abort      # Отменить слияние
git rebase --abort     # Отменить rebase
```

### Посмотреть конфликты
```bash
git diff --name-only --diff-filter=U  # Файлы с конфликтами
git diff                               # Детали конфликтов
```

## 5. Сброс проекта

Если что-то пошло не так, вы всегда можете начать заново:

```bash
# Вернуться к начальному состоянию
git reset --hard main
git clean -fd

# Удалить все ветки кроме main
git branch | grep -v "main" | xargs git branch -D
```

## 6. Следующие шаги

1. **Изучите README.md** - полная документация проекта
2. **Откройте SOLUTIONS.md** - подробные решения всех конфликтов
3. **Экспериментируйте** - создавайте свои конфликты
4. **Практикуйтесь** - повторяйте упражнения

## 7. Чек-лист навыков

После прохождения этого туториала вы будете уметь:

- ✅ Распознавать типы git конфликтов
- ✅ Разрешать merge конфликты вручную
- ✅ Работать с rebase конфликтами
- ✅ Обрабатывать конфликты удаления/изменения
- ✅ Решать проблемы с переименованием файлов
- ✅ Использовать git merge tools
- ✅ Применять стратегии предотвращения конфликтов

## 8. Дополнительные ресурсы

- [Git документация](https://git-scm.com/doc)
- [Pro Git книга](https://git-scm.com/book/ru/v2)
- [GitHub Git Cheat Sheet](https://education.github.com/git-cheat-sheet-education.pdf)

---

**Удачи в обучении! 🎯**
