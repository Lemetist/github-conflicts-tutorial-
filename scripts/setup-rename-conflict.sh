#!/bin/bash

# Скрипт для создания конфликта переименования

echo "🚀 Настройка демонстрации конфликта переименования..."

# Проверяем, инициализирован ли git
if [ ! -d .git ]; then
    echo "❌ Git не инициализирован. Запустите 'git init' сначала."
    exit 1
fi

# Убедимся, что мы на ветке main
if ! git rev-parse --verify main >/dev/null 2>&1; then
    echo "❌ Ветка main не существует. Создайте её сначала."
    exit 1
fi

# Сохраняем незакоммиченные изменения если есть
git stash push -m "Временное сохранение перед демо rename конфликта" 2>/dev/null || true

# Удаляем старые тестовые ветки если они есть
git branch -D rename-to-greetings 2>/dev/null || true
git branch -D rename-to-welcome 2>/dev/null || true

# Удаляем файлы если они существуют в main
for file in examples/original.py examples/greetings.py examples/welcome.py; do
    if [ -f "$file" ]; then
        git rm -f "$file" 2>/dev/null || rm -f "$file"
    fi
done
git commit -m "Очистка перед демо rename" -q 2>/dev/null || true

echo "📝 Переключаемся на main..."
git checkout main -q

echo "📝 Создаём базовую ветку с файлом..."
git checkout -b temp-base -q

# Создаём файл
cat > examples/original.py << 'EOF'
def hello():
    """Функция приветствия"""
    print("Hello, World!")

if __name__ == "__main__":
    hello()
EOF

git add examples/original.py
git commit -m "Добавлен файл original.py" -q

# Создаём ветку где файл будет переименован в greetings.py
echo "📝 Создаём ветку rename-to-greetings..."
git checkout -b rename-to-greetings -q

git mv examples/original.py examples/greetings.py
git commit -m "Переименовали original.py в greetings.py" -q

# Возвращаемся на temp-base и переименовываем в другое имя
echo "📝 Создаём ветку rename-to-welcome..."
git checkout temp-base -q
git checkout -b rename-to-welcome -q

git mv examples/original.py examples/welcome.py
git commit -m "Переименовали original.py в welcome.py" -q

# Удаляем временную ветку
git branch -D temp-base 2>/dev/null || true

echo ""
echo "✅ Ветки для конфликта переименования созданы!"
echo ""
echo "📚 Текущая ветка: rename-to-welcome"
echo ""
echo "💡 Попробуйте слить ветку rename-to-greetings:"
echo "   git merge rename-to-greetings"
echo ""
echo "⚠️ Git попытается автоматически разрешить конфликт,"
echo "   но вам нужно будет решить какое имя оставить."
echo ""
echo "🔧 Для разрешения:"
echo "   1. Посмотрите статус: git status"
echo "   2. Выберите одно из имён файла"
echo "   3. Удалите ненужный файл если появились оба"
echo "   4. git add ."
echo "   5. git commit"
echo ""
echo "🔄 Чтобы вернуться к начальному состоянию:"
echo "   git merge --abort  # если в процессе merge"
echo "   git checkout main"
echo "   git branch -D rename-to-greetings rename-to-welcome"
echo ""
