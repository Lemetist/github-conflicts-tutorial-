# Решения Git Конфликтов

Этот файл содержит подробные решения для различных типов конфликтов.

## 1. Конфликт при слиянии (Merge Conflict)

### Проблема
Две ветки изменили одни и те же строки в файле.

### Пример конфликта в `examples/simple.txt`:
```
Это простой текстовый файл для демонстрации конфликтов.

<<<<<<< HEAD
Строка 1: Изменено в feature-2
Строка 2: Эта строка останется без изменений
Строка 3: Также изменено в feature-2
=======
Строка 1: Изменено в feature-1
Строка 2: Эта строка останется без изменений
Строка 3: Также изменено в feature-1
>>>>>>> feature-1
Строка 4: Неизменяемая строка
Строка 5: Финальная строка файла
```

### Решение 1: Выбрать одну версию
```bash
# Выбрать версию из текущей ветки (HEAD)
git checkout --ours examples/simple.txt
git add examples/simple.txt
git commit

# ИЛИ выбрать версию из другой ветки
git checkout --theirs examples/simple.txt
git add examples/simple.txt
git commit
```

### Решение 2: Объединить вручную
Отредактируйте файл и удалите маркеры:
```
Это простой текстовый файл для демонстрации конфликтов.

Строка 1: Объединённая версия из обеих веток
Строка 2: Эта строка останется без изменений
Строка 3: Также объединённая версия
Строка 4: Неизменяемая строка
Строка 5: Финальная строка файла
```

Затем:
```bash
git add examples/simple.txt
git commit -m "Разрешён конфликт слияния в simple.txt"
```

### Решение 3: Использовать merge tool
```bash
# Использовать встроенный merge tool
git mergetool

# Или указать конкретный инструмент
git mergetool --tool=vimdiff
# или
code examples/simple.txt
```

---

## 2. Конфликт при Rebase

### Проблема
При попытке переместить коммиты на новую базу возникают конфликты.

### Пример в `examples/config.json`:
```json
{
  "app": {
    "name": "ConflictDemo",
<<<<<<< HEAD
    "version": "1.5.0",
    "port": 8080,
    "environment": "staging"
=======
    "version": "2.0.0",
    "port": 3000,
    "environment": "production"
>>>>>>> Обновление версии и окружения в feature
  },
  "database": {
    "host": "localhost",
    "port": 5432,
    "name": "conflicts_db"
  }
}
```

### Решение
```bash
# 1. Разрешите конфликт вручную в файле
# 2. Сохраните правильную версию, например:
{
  "app": {
    "name": "ConflictDemo",
    "version": "2.0.0",
    "port": 8080,
    "environment": "production"
  },
  "database": {
    "host": "localhost",
    "port": 5432,
    "name": "conflicts_db"
  }
}

# 3. Добавьте файл
git add examples/config.json

# 4. Продолжите rebase
git rebase --continue

# Если что-то пошло не так, отмените rebase
git rebase --abort
```

---

## 3. Конфликт удаления/изменения

### Проблема
Файл был удалён в одной ветке и изменён в другой.

### Сообщение Git:
```
CONFLICT (modify/delete): examples/to-delete.txt deleted in delete-file 
and modified in HEAD. Version HEAD of examples/to-delete.txt left in tree.
```

### Решение 1: Оставить файл (сохранить изменения)
```bash
# Файл уже в рабочей директории с изменениями
git add examples/to-delete.txt
git commit -m "Сохранён изменённый файл"
```

### Решение 2: Удалить файл (принять удаление)
```bash
git rm examples/to-delete.txt
git commit -m "Подтверждено удаление файла"
```

### Рекомендация
Обсудите с командой:
- Если файл больше не нужен → удалите
- Если изменения важны → сохраните
- Если изменения можно перенести в другой файл → сделайте это

---

## 4. Конфликт переименования

### Проблема
Файл был переименован по-разному в двух ветках.

### Сообщение Git:
```
CONFLICT (rename/rename): Rename "examples/original.py"->"examples/welcome.py" 
in HEAD. Rename "examples/original.py"->"examples/greetings.py" in rename-to-greetings
```

### Решение
```bash
# 1. Посмотрите статус
git status

# 2. Выберите нужное имя (или создайте новое)
# Вариант А: Использовать welcome.py
git rm examples/greetings.py
git add examples/welcome.py
git commit -m "Выбрано имя welcome.py"

# Вариант Б: Использовать greetings.py
git rm examples/welcome.py
git add examples/greetings.py
git commit -m "Выбрано имя greetings.py"

# Вариант В: Использовать совершенно новое имя
git mv examples/welcome.py examples/hello.py
git rm examples/greetings.py
git add examples/hello.py
git commit -m "Переименовано в hello.py"
```

---

## 5. Множественные конфликты

### Проблема
Конфликты в нескольких файлах одновременно.

### Решение
```bash
# 1. Посмотрите все конфликтующие файлы
git status
# или
git diff --name-only --diff-filter=U

# 2. Разрешите каждый файл по очереди
git add <file1>
git add <file2>
git add <file3>

# 3. Проверьте, что все конфликты разрешены
git status

# 4. Завершите слияние
git commit
```

---

## Полезные команды для работы с конфликтами

### Просмотр конфликтов
```bash
# Показать файлы с конфликтами
git diff --name-only --diff-filter=U

# Показать детали конфликта
git diff

# Показать конфликт в стиле diff3 (с общим предком)
git config merge.conflictstyle diff3
```

### Отмена операций
```bash
# Отменить слияние
git merge --abort

# Отменить rebase
git rebase --abort

# Отменить изменения в файле
git checkout -- <file>

# Вернуться к версии из HEAD
git checkout HEAD -- <file>
```

### Стратегии слияния
```bash
# Использовать стратегию "ours" (наша версия)
git merge -X ours <branch>

# Использовать стратегию "theirs" (их версия)
git merge -X theirs <branch>

# Рекурсивная стратегия с терпением
git merge -X patience <branch>
```

---

## Предотвращение конфликтов

### 1. Частая синхронизация
```bash
# Регулярно обновляйте свою ветку
git pull origin main --rebase
```

### 2. Маленькие коммиты
```bash
# Делайте атомарные коммиты
git add -p  # Интерактивное добавление изменений
git commit -m "Конкретное изменение"
```

### 3. Коммуникация в команде
- Сообщайте о работе над общими файлами
- Используйте code review
- Планируйте крупные рефакторинги

### 4. Использование .gitattributes
```bash
# Создайте .gitattributes
echo "*.json merge=union" >> .gitattributes
echo "package-lock.json merge=ours" >> .gitattributes
```

---

## Дополнительные инструменты

### VS Code
- Встроенный 3-way merge editor
- GitLens расширение
- Git Graph для визуализации

### Консольные инструменты
```bash
# Vimdiff
git mergetool --tool=vimdiff

# Meld (GUI)
git mergetool --tool=meld

# KDiff3
git mergetool --tool=kdiff3
```

### Настройка merge tool
```bash
# Установить VS Code как merge tool
git config --global merge.tool vscode
git config --global mergetool.vscode.cmd 'code --wait $MERGED'

# Отключить создание .orig файлов
git config --global mergetool.keepBackup false
```

---

## Сложные сценарии

### Конфликт в бинарных файлах
```bash
# Выбрать нашу версию
git checkout --ours path/to/binary/file

# Выбрать их версию  
git checkout --theirs path/to/binary/file

git add path/to/binary/file
git commit
```

### Конфликт в package-lock.json или yarn.lock
```bash
# Удалить файл и пересоздать
git checkout --theirs package-lock.json
npm install
git add package-lock.json
git commit
```

### Cherry-pick с конфликтами
```bash
# При конфликте во время cherry-pick
git cherry-pick <commit-hash>

# Разрешите конфликты
git add <resolved-files>

# Продолжите cherry-pick
git cherry-pick --continue

# Или отмените
git cherry-pick --abort
```

---

## Чек-лист разрешения конфликта

- [ ] Выполните `git status` для понимания ситуации
- [ ] Определите тип конфликта
- [ ] Откройте конфликтующие файлы
- [ ] Найдите маркеры `<<<<<<<`, `=======`, `>>>>>>>`
- [ ] Обсудите с командой если неясно какую версию брать
- [ ] Разрешите конфликт (вручную или через tool)
- [ ] Удалите все маркеры конфликта
- [ ] Протестируйте изменения
- [ ] Добавьте файлы: `git add <files>`
- [ ] Завершите операцию: `git commit` или `git rebase --continue`
- [ ] Проверьте результат: `git log --oneline --graph`

---

**Помните:** Конфликты — это нормальная часть работы с Git. Главное — не паниковать и следовать систематическому подходу! 🚀
