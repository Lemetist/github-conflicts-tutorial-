#!/bin/bash

# Скрипт для создания простого конфликта при слиянии

echo "🚀 Настройка демонстрации конфликта при слиянии..."

# Проверяем, инициализирован ли git
if [ ! -d .git ]; then
    echo "❌ Git не инициализирован. Запустите 'git init' сначала."
    exit 1
fi

# Сохраняем текущую ветку
CURRENT_BRANCH=$(git branch --show-current)

echo "📝 Создаём ветку feature-1..."
git checkout -b feature-1

# Изменяем файл в feature-1
cat > examples/simple.txt << 'EOF'
Это простой текстовый файл для демонстрации конфликтов.

Строка 1: Изменено в feature-1
Строка 2: Эта строка останется без изменений
Строка 3: Также изменено в feature-1
Строка 4: Неизменяемая строка
Строка 5: Финальная строка файла
EOF

git add examples/simple.txt
git commit -m "Изменения в feature-1"

echo "📝 Возвращаемся в main и создаём ветку feature-2..."
git checkout main

git checkout -b feature-2

# Изменяем тот же файл в feature-2
cat > examples/simple.txt << 'EOF'
Это простой текстовый файл для демонстрации конфликтов.

Строка 1: Изменено в feature-2
Строка 2: Эта строка останется без изменений
Строка 3: Также изменено в feature-2
Строка 4: Неизменяемая строка
Строка 5: Финальная строка файла
EOF

git add examples/simple.txt
git commit -m "Изменения в feature-2"

echo ""
echo "✅ Конфликтующие ветки созданы!"
echo ""
echo "📚 Теперь попробуйте слить ветки:"
echo "   git merge feature-1"
echo ""
echo "💡 Это создаст конфликт в файле examples/simple.txt"
echo ""
echo "🔧 Для разрешения:"
echo "   1. Откройте examples/simple.txt"
echo "   2. Найдите маркеры <<<<<<< HEAD, =======, >>>>>>>"
echo "   3. Выберите нужный вариант или объедините изменения"
echo "   4. Удалите маркеры конфликта"
echo "   5. git add examples/simple.txt"
echo "   6. git commit"
echo ""
