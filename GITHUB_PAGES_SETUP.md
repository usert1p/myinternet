# GitHub Pages Deploy Instructions

## Пошаговая инструкция по загрузке на GitHub Pages

### Шаг 1: Создать аккаунт на GitHub (если его еще нет)
- Перейдите на https://github.com
- Нажмите "Sign up"
- Заполните данные и создайте аккаунт

### Шаг 2: Создать новый репозиторий

1. Зайдите на https://github.com/new
2. **Repository name**: `moyinternet` (или любое другое имя)
3. **Description**: `VPN Service Website - мой интернет`
4. Выберите **Public** (для публичного доступа)
5. НЕ инициализируйте README, .gitignore или лицензию (уже есть локально)
6. Нажмите "Create repository"

### Шаг 3: Добавить удаленный репозиторий и запушить код

Скопируйте и выполните эту команду в PowerShell (замените `YOUR_USERNAME` на ваш username GitHub):

```powershell
cd c:\Users\Батя\мойинет
git remote add origin https://github.com/YOUR_USERNAME/moyinternet.git
git branch -M main
git push -u origin main
```

**Пример** (если ваш username "flowr691"):
```powershell
git remote add origin https://github.com/flowr691/moyinternet.git
git branch -M main
git push -u origin main
```

При запросе введите:
- **Username**: Ваш GitHub username
- **Password**: Personal Access Token (см. Шаг 4)

### Шаг 4: Создать Personal Access Token

Если получите ошибку аутентификации:

1. Зайдите на https://github.com/settings/tokens
2. Нажмите "Generate new token"
3. Дайте имя токену: `GitHub Pages Deploy`
4. Выберите scopes: `repo` (полный доступ к репозиториям)
5. Нажмите "Generate token"
6. **Скопируйте токен** (он больше не будет виден!)
7. Используйте его вместо пароля при git push

### Шаг 5: Включить GitHub Pages

1. Зайдите на страницу вашего репозитория: `https://github.com/YOUR_USERNAME/moyinternet`
2. Нажмите на **Settings**
3. Слева найдите **Pages**
4. В разделе "Source" выберите:
   - Branch: `main`
   - Folder: `/ (root)`
5. Нажмите **Save**
6. Подождите ~1 минуту

### Шаг 6: Проверить результат

Ваш сайт будет доступен по адресу:

```
https://YOUR_USERNAME.github.io/moyinternet
```

**Пример** (если username "flowr671"):
```
https://flowr691.github.io/moyinternet
```

Статус публикации можно проверить в разделе **Settings > Pages** (обычно "Your site is live at...")

---

## ⚡ Альтернативный способ: Через git push через SSH

Если хотите избежать ввода токена каждый раз:

1. Сгенерируйте SSH ключ (если его нет):
```powershell
ssh-keygen -t ed25519 -C "flowr691@gmail.com"
```

2. Добавьте SSH ключ на GitHub:
   - https://github.com/settings/keys
   - Нажмите "New SSH key"
   - Вставьте содержимое файла `C:\Users\Батя\.ssh\id_ed25519.pub`

3. Измените URL репозитория на SSH:
```powershell
cd c:\Users\Батя\мойинет
git remote set-url origin git@github.com:YOUR_USERNAME/moyinternet.git
git push -u origin main
```

---

## 📝 Дальнейшие обновления

После первой загрузки, для обновления сайта просто:

```powershell
cd c:\Users\Батя\мойинет
git add .
git commit -m "Описание изменений"
git push
```

Сайт обновится автоматически в течение ~30 секунд.

---

## ✅ Проверка статуса

Проверить статус развертывания:

1. Зайдите в репозиторий
2. Нажмите на **Settings > Pages**
3. Посмотрите статус развертывания
4. Нажмите на "Visit site" когда готово

---

## 🔗 Полезные ссылки

- GitHub Documentation: https://docs.github.com/en/pages
- Создание Personal Token: https://github.com/settings/tokens
- SSH ключи: https://docs.github.com/en/authentication/connecting-to-github-with-ssh
