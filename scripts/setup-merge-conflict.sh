#!/bin/bash

# Скрипт для создания простого конфликта при слиянии

echo "🚀 Настройка демонстрации конфликта при слиянии..."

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
git stash push -m "Временное сохранение перед демо конфликта" 2>/dev/null || true

# Удаляем старые тестовые ветки если они есть
git branch -D feature-1 2>/dev/null || true
git branch -D feature-2 2>/dev/null || true

echo "📝 Переключаемся на main..."
git checkout main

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
git commit -m "Изменения в feature-1" -q

echo "📝 Возвращаемся в main и создаём ветку feature-2..."
git checkout main -q

git checkout -b feature-2 -q

# Изменяем тот же файл в feature-2 (конфликтующие изменения)
cat > examples/simple.txt << 'EOF'
Это простой текстовый файл для демонстрации конфликтов.

Строка 1: Изменено в feature-2
Строка 2: Эта строка останется без изменений
Строка 3: Также изменено в feature-2
Строка 4: Неизменяемая строка
Строка 5: Финальная строка файла
EOF

git add examples/simple.txt
git commit -m "Изменения в feature-2" -q

echo ""
echo "✅ Конфликтующие ветки созданы!"
echo ""
echo "📚 Текущая ветка: feature-2"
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
echo "🔄 Чтобы вернуться к начальному состоянию:"
echo "   git checkout main"
echo "   git branch -D feature-1 feature-2"
echo ""
