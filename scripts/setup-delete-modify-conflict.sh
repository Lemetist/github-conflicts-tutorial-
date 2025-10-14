#!/bin/bash

# Скрипт для создания конфликта удаления/изменения

echo "🚀 Настройка демонстрации конфликта удаления/изменения..."

# Проверяем, инициализирован ли git
if [ ! -d .git ]; then
    echo "❌ Git не инициализирован. Запустите 'git init' сначала."
    exit 1
fi

echo "📝 Создаём файл для демонстрации..."

# Создаём новый файл
cat > examples/to-delete.txt << 'EOF'
Этот файл будет удалён в одной ветке
и изменён в другой, что создаст конфликт.

Исходное содержимое файла.
EOF

git add examples/to-delete.txt
git commit -m "Добавлен файл для демонстрации конфликта удаления"

# Создаём ветку где файл будет удалён
echo "📝 Создаём ветку delete-file..."
git checkout -b delete-file

git rm examples/to-delete.txt
git commit -m "Удалён файл to-delete.txt"

# Возвращаемся в main и создаём ветку где файл будет изменён
echo "📝 Возвращаемся в main и создаём ветку modify-file..."
git checkout main
git checkout -b modify-file

cat > examples/to-delete.txt << 'EOF'
Этот файл будет удалён в одной ветке
и изменён в другой, что создаст конфликт.

ИЗМЕНЁННОЕ содержимое:
- Добавлена новая функциональность
- Улучшена документация
- Исправлены ошибки
EOF

git add examples/to-delete.txt
git commit -m "Изменён файл to-delete.txt"

echo ""
echo "✅ Ветки для конфликта удаления/изменения созданы!"
echo ""
echo "📚 Текущая ветка: modify-file"
echo ""
echo "💡 Попробуйте слить ветку delete-file:"
echo "   git merge delete-file"
echo ""
echo "⚠️ Это создаст конфликт типа 'modify/delete'!"
echo ""
echo "🔧 У вас будет два варианта:"
echo "   1. Оставить изменённый файл:"
echo "      git add examples/to-delete.txt"
echo "      git commit"
echo ""
echo "   2. Подтвердить удаление:"
echo "      git rm examples/to-delete.txt"
echo "      git commit"
echo ""
echo "📝 Обратный сценарий (из ветки delete-file):"
echo "   git checkout delete-file"
echo "   git merge modify-file"
echo ""
