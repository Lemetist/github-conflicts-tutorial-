#!/bin/bash

# Скрипт для создания конфликта переименования

echo "🚀 Настройка демонстрации конфликта переименования..."

# Проверяем, инициализирован ли git
if [ ! -d .git ]; then
    echo "❌ Git не инициализирован. Запустите 'git init' сначала."
    exit 1
fi

echo "📝 Создаём файл для демонстрации..."

# Создаём файл
cat > examples/original.py << 'EOF'
def hello():
    """Функция приветствия"""
    print("Hello, World!")

if __name__ == "__main__":
    hello()
EOF

git add examples/original.py
git commit -m "Добавлен файл original.py"

# Создаём ветку где файл будет переименован в greetings.py
echo "📝 Создаём ветку rename-to-greetings..."
git checkout -b rename-to-greetings

git mv examples/original.py examples/greetings.py
git commit -m "Переименовали original.py в greetings.py"

# Возвращаемся в main и переименовываем в другое имя
echo "📝 Возвращаемся в main и создаём ветку rename-to-welcome..."
git checkout main
git checkout -b rename-to-welcome

git mv examples/original.py examples/welcome.py
git commit -m "Переименовали original.py в welcome.py"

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
