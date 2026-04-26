# Quick Start: GitHub Pages Upload для usert1p

## ✅ Что уже готово

- ✅ Git репозиторий инициализирован
- ✅ Все файлы сайта добавлены (2 коммита)
- ✅ Проект готов к загрузке

## 🚀 Загрузка в 3 шага

### Шаг 1️⃣: Создать Personal Access Token на GitHub

1. Перейдите по ссылке: **https://github.com/settings/tokens/new**
2. Дайте имя токену: `GitHub Pages Deploy`
3. Выберите срок: выберите любой (рекомендуется "No expiration")
4. Выберите scopes: ✅ `repo` (полный доступ к репозиториям)
5. Нажмите "Generate token"
6. **СКОПИРУЙТЕ токен** (он больше не будет виден!)
7. Сохраните токен в безопасном месте

### Шаг 2️⃣: Загрузить в PowerShell

Откройте PowerShell в папке проекта и выполните команды:

```powershell
cd c:\Users\Батя\мойинет

git remote add origin https://usert1p:YOUR_TOKEN@github.com/usert1p/moyinternet.git
git branch -M main
git push -u origin main
```

**Замените `YOUR_TOKEN` на скопированный токен!**

Пример:
```powershell
git remote add origin https://usert1p:ghp_x1Y2z3A4b5C6d7E8f9G0h1I2j3K4l5M@github.com/usert1p/moyinternet.git
```

### Шаг 3️⃣: Включить GitHub Pages

1. Зайдите на: **https://github.com/usert1p/moyinternet/settings/pages**
2. В разделе "Source":
   - Branch: выберите **`main`**
   - Folder: выберите **`/ (root)`**
3. Нажмите **Save**
4. Подождите 1-2 минуты

## 🎉 Готово!

Ваш сайт будет доступен на:

```
https://usert1p.github.io/moyinternet
```

---

## 🛠️ Альтернативный способ (через git config)

Если предыдущий способ не сработал, используйте:

```powershell
cd c:\Users\Батя\мойинет

git remote add origin https://github.com/usert1p/moyinternet.git
git branch -M main
git push -u origin main
```

Git запросит ваше имя и пароль:
- **Username**: `usert1p`
- **Password**: Ваш Personal Access Token

---

## 📋 Проверка статуса

Чтобы проверить, загрузилось ли все правильно:

```powershell
git remote -v
```

Должно вывести:
```
origin  https://usert1p:...@github.com/usert1p/moyinternet.git (fetch)
origin  https://usert1p:...@github.com/usert1p/moyinternet.git (push)
```

---

## 📝 Дальнейшие обновления

После первой загрузки, для обновления сайта:

```powershell
cd c:\Users\Батя\мойинет
git add .
git commit -m "Описание изменений"
git push
```

---

## ❓ Частые ошибки

**Ошибка: `fatal: repository not found`**
- Проверьте правильность username в URL
- Убедитесь что репозиторий создан на GitHub

**Ошибка: `fatal: Authentication failed`**
- Проверьте что Token правильно скопирован
- Убедитесь что Token еще не истек

**Ошибка: `error: pathspec 'main' did not match any files`**
- Просто пропустите эту ошибку, git сам создаст ветку main

---

## 🔗 Полезные ссылки

- Создание Personal Token: https://github.com/settings/tokens/new
- Мой репозиторий: https://github.com/usert1p/moyinternet
- GitHub Pages Settings: https://github.com/usert1p/moyinternet/settings/pages
- GitHub Documentation: https://docs.github.com/en/pages
