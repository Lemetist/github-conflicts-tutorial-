#!/usr/bin/env python3
"""
Простое приложение для демонстрации git конфликтов
"""

def greet(name):
    """Приветствие пользователя"""
    return f"Привет, {name}!"

def calculate_sum(a, b):
    """Вычисление суммы двух чисел"""
    return a + b

def main():
    """Главная функция"""
    print("Добро пожаловать в демо приложение!")
    result = calculate_sum(5, 3)
    print(f"Результат: {result}")
    print(greet("Разработчик"))
    print(greet("Разработчик"))

if __name__ == "__main__":
    main()
