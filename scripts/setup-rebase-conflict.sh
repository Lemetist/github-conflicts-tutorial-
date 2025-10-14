#!/bin/bash

# Скрипт для создания конфликта при rebase

echo "🚀 Настройка демонстрации конфликта при rebase..."

# Проверяем, инициализирован ли git
if [ ! -d .git ]; then
    echo "❌ Git не инициализирован. Запустите 'git init' сначала."
    exit 1
fi

echo "📝 Создаём базовую ветку main с несколькими коммитами..."
git checkout main

# Добавляем первый коммит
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
git commit -m "Базовая конфигурация приложения"

# Создаём feature ветку от этого момента
echo "📝 Создаём feature ветку..."
git checkout -b feature-rebase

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
git commit -m "Обновление версии и окружения в feature"

# Возвращаемся в main и делаем конфликтующие изменения
echo "📝 Добавляем конфликтующие изменения в main..."
git checkout main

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
git commit -m "Обновление порта и версии в main"

# Возвращаемся в feature ветку
git checkout feature-rebase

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
