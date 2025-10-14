#!/bin/bash

# Скрипт для создания конфликта удаления/изменения

echo "🚀 Настройка демонстрации конфликта удаления/изменения..."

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
git stash push -m "Временное сохранение перед демо delete/modify конфликта" 2>/dev/null || true

# Удаляем старые тестовые ветки если они есть
git branch -D delete-file 2>/dev/null || true
git branch -D modify-file 2>/dev/null || true

# Удаляем файл если он существует в main
if [ -f examples/to-delete.txt ]; then
    git rm -f examples/to-delete.txt 2>/dev/null || rm -f examples/to-delete.txt
    git commit -m "Очистка перед демо" -q 2>/dev/null || true
fi

echo "📝 Переключаемся на main..."
git checkout main -q

echo "📝 Создаём базовую ветку с файлом..."
git checkout -b temp-base -q

# Создаём новый файл
cat > examples/to-delete.txt << 'EOF'
Этот файл будет удалён в одной ветке
и изменён в другой, что создаст конфликт.

Исходное содержимое файла.
EOF

git add examples/to-delete.txt
git commit -m "Добавлен файл для демонстрации конфликта удаления" -q

# Создаём ветку где файл будет удалён
echo "📝 Создаём ветку delete-file..."
git checkout -b delete-file -q

git rm examples/to-delete.txt
git commit -m "Удалён файл to-delete.txt" -q

# Возвращаемся на temp-base и создаём ветку где файл будет изменён
echo "📝 Создаём ветку modify-file..."
git checkout temp-base -q
git checkout -b modify-file -q

cat > examples/to-delete.txt << 'EOF'
Этот файл будет удалён в одной ветке
и изменён в другой, что создаст конфликт.

ИЗМЕНЁННОЕ содержимое:
- Добавлена новая функциональность
- Улучшена документация
- Исправлены ошибки
EOF

git add examples/to-delete.txt
git commit -m "Изменён файл to-delete.txt" -q

# Удаляем временную ветку
git branch -D temp-base 2>/dev/null || true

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
echo "🔄 Чтобы вернуться к начальному состоянию:"
echo "   git merge --abort  # если в процессе merge"
echo "   git checkout main"
echo "   git branch -D delete-file modify-file"
echo ""
