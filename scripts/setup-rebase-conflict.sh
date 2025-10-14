#!/bin/bash

# Скрипт для создания конфликта при rebase

echo "🚀 Настройка демонстрации конфликта при rebase..."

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
git stash push -m "Временное сохранение перед демо rebase конфликта" 2>/dev/null || true

# Удаляем старые тестовые ветки если они есть
git branch -D feature-rebase 2>/dev/null || true

echo "📝 Переключаемся на main..."
git checkout main -q

# Создаём временную ветку для базы
echo "📝 Создаём базу для feature ветки..."
git checkout -b temp-base -q

# Добавляем базовый коммит с исходной конфигурацией
cat > examples/config.json << 'EOF'
{
  "app": {
    "name": "ConflictDemo",
    "version": "1.0.0",
    "port": 3000,
    "environment": "development"
  },
  "database": {
    "host": "localhost",
    "port": 5432,
    "name": "conflicts_db"
  }
}
EOF

git add examples/config.json
git commit -m "Базовая конфигурация для rebase демо" -q

# Создаём feature ветку от этой базы
echo "📝 Создаём feature ветку..."
git checkout -b feature-rebase -q

# Делаем изменения в feature ветке
cat > examples/config.json << 'EOF'
{
  "app": {
    "name": "ConflictDemo",
    "version": "2.0.0",
    "port": 3000,
    "environment": "production"
  },
  "database": {
    "host": "localhost",
    "port": 5432,
    "name": "conflicts_db"
  }
}
EOF

git add examples/config.json
git commit -m "Обновление версии и окружения в feature" -q

# Возвращаемся в temp-base и создаем изменения которые будут в main
echo "📝 Создаём конфликтующие изменения для main..."
git checkout temp-base -q

cat > examples/config.json << 'EOF'
{
  "app": {
    "name": "ConflictDemo",
    "version": "1.5.0",
    "port": 8080,
    "environment": "staging"
  },
  "database": {
    "host": "localhost",
    "port": 5432,
    "name": "conflicts_db"
  }
}
EOF

git add examples/config.json
git commit -m "Обновление порта и версии (будет конфликт с feature)" -q

# Переключаемся обратно на feature ветку
git checkout feature-rebase -q

# Удаляем временную ветку
git branch -D temp-base 2>/dev/null || true

echo ""
echo "✅ Ветки для rebase конфликта созданы!"
echo ""
echo "📚 Текущая ветка: feature-rebase"
echo ""
echo "💡 Попробуйте сделать rebase на main:"
echo "   git rebase main"
echo ""
echo "🔧 Это создаст конфликт в файле examples/config.json"
echo ""
echo "🛠️ Для разрешения конфликта при rebase:"
echo "   1. Откройте examples/config.json"
echo "   2. Разрешите конфликт"
echo "   3. git add examples/config.json"
echo "   4. git rebase --continue"
echo ""
echo "⚠️ Или отмените rebase:"
echo "   git rebase --abort"
echo ""
echo "🔄 Чтобы вернуться к начальному состоянию:"
echo "   git rebase --abort  # если в процессе rebase"
echo "   git checkout main"
echo "   git branch -D feature-rebase"
echo ""
