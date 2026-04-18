# Nivelir - Бізнес-школа корпоративного навчання

Сучасний веб-сайт для бізнес-школи з інтеграцією Telegram бота для прийому заявок на консультації.

## ✨ Особливості

### 🎨 Frontend
- ✅ Сучасний дизайн з анімаціями (Framer Motion)
- ✅ Адаптивна верстка для всіх пристроїв
- ✅ Плавна навігація між розділами
- ✅ Інтерактивні форми консультацій
- ✅ Toast сповіщення про статус відправки

### 🤖 Telegram Bot
- ✅ Миттєві сповіщення адміністратору
- ✅ Форма консультації
- ✅ Форма корпоративної пропозиції
- ✅ Валідація даних
- ✅ Красиве форматування повідомлень

## 🚀 Швидкий старт

### 1. Налаштування Telegram бота

Детальна інструкція: [QUICK_START.md](./QUICK_START.md)

**Коротко:**
1. Створіть бота у [@BotFather](https://t.me/BotFather)
2. Отримайте Chat ID у [@userinfobot](https://t.me/userinfobot)
3. Створіть файл `.env`:
```env
TELEGRAM_BOT_TOKEN=ваш_токен
ADMIN_CHAT_ID=ваш_chat_id
PORT=3001
```

### 2. Встановлення залежностей

```bash
# Залежності фронтенду
npm install

# Залежності бота
cd server
npm install
cd ..
```

### 3. Запуск проекту

**Windows (автоматично):**
```bash
start-all.bat
```

**Вручну (2 термінали):**

Термінал 1 - Telegram Bot:
```bash
cd server
npm start
```

Термінал 2 - Frontend:
```bash
npm run dev
```

### 4. Відкрийте в браузері

- Frontend: http://localhost:5173
- Bot API: http://localhost:3001

## 📚 Документація

- 📖 [Швидкий старт](./QUICK_START.md) - Запуск за 5 хвилин
- 🤖 [Налаштування Telegram бота](./TELEGRAM_BOT_SETUP.md) - Детальна інструкція
- 🏗️ [Архітектура системи](./SYSTEM_ARCHITECTURE.md) - Технічна документація
- 🔧 [Server README](./server/README.md) - Документація бекенду

## 🛠️ Технології

### Frontend
- **React 18** - UI бібліотека
- **TypeScript** - Типізація
- **Vite** - Збірка проекту
- **Tailwind CSS** - Стилізація
- **Framer Motion** - Анімації
- **Radix UI** - Компоненти форм
- **React Hook Form** - Управління формами
- **Zod** - Валідація схем

### Backend
- **Node.js** - Серверне середовище
- **Express** - Веб-фреймворк
- **node-telegram-bot-api** - Telegram Bot API
- **CORS** - Cross-Origin Resource Sharing
- **dotenv** - Змінні оточення

## 📁 Структура проекту

```
nivelir/
├── src/
│   ├── components/
│   │   ├── CTA.tsx                    # Секція з кнопками
│   │   ├── ConsultationDialog.tsx     # Форма консультації
│   │   ├── Navbar.tsx                 # Навігація
│   │   ├── Hero.tsx                   # Головна секція
│   │   ├── Courses.tsx                # Курси
│   │   ├── Services.tsx               # Послуги
│   │   └── ...
│   ├── pages/
│   │   └── Index.tsx                  # Головна сторінка
│   └── ...
├── server/
│   ├── bot.js                         # Telegram бот
│   ├── check-setup.js                 # Перевірка налаштувань
│   ├── package.json                   # Залежності сервера
│   └── README.md                      # Документація сервера
├── .env                               # Конфігурація (не в git!)
├── .env.example                       # Приклад конфігурації
├── start-all.bat                      # Скрипт запуску (Windows)
├── QUICK_START.md                     # Швидкий старт
├── TELEGRAM_BOT_SETUP.md              # Налаштування бота
└── SYSTEM_ARCHITECTURE.md             # Архітектура
```

## 🔧 Корисні команди

### Frontend
```bash
npm run dev          # Запуск dev сервера
npm run build        # Збірка для продакшн
npm run preview      # Перегляд збірки
npm run test         # Запуск тестів
npm run lint         # Перевірка коду
```

### Backend
```bash
cd server
npm start            # Запуск бота
npm run dev          # Запуск з auto-reload
npm run check        # Перевірка налаштувань
```

## 🐛 Вирішення проблем

### Бот не відповідає
```bash
cd server
npm run check  # Перевірка конфігурації
```

### Помилка CORS
Переконайтеся, що обидва сервери запущені:
- Frontend: http://localhost:5173
- Backend: http://localhost:3001

### Повідомлення не приходять
1. Перевірте токен та Chat ID в `.env`
2. Відправте `/start` боту в Telegram
3. Перевірте логи сервера

## 🚀 Розгортання

### Frontend (Vercel/Netlify)
```bash
npm run build
# Завантажте папку dist
```

### Backend (VPS/Cloud)
```bash
cd server
npm install
pm2 start bot.js --name nivelir-bot
pm2 startup
pm2 save
```

Не забудьте:
- Встановити змінні оточення на сервері
- Оновити URL API в `ConsultationDialog.tsx`
- Налаштувати HTTPS

## 📞 Що отримує адміністратор

```
📋 Консультація

👤 Ім'я: Іван Іванов
📱 Телефон: +380501234567
📧 Email: ivan@example.com
🏢 Компанія: ТОВ "Компанія"

💬 Повідомлення:
Цікавить корпоративне навчання

⏰ Дата: 23.01.2026, 14:30:25
```

## 🔐 Безпека

⚠️ **ВАЖЛИВО:**
- Ніколи не коммітьте `.env` файл
- Не діліться токеном бота
- Використовуйте HTTPS в продакшн
- Додайте rate limiting для API
- Обмежте CORS конкретним доменом

## 📈 Можливі покращення

- [ ] База даних для зберігання заявок
- [ ] Email сповіщення
- [ ] CRM інтеграція
- [ ] Аналітика заявок
- [ ] Адмін панель
- [ ] Мультимовність
- [ ] A/B тестування форм

## 📄 Ліцензія

Цей проект створений для бізнес-школи Nivelir.

## 🤝 Підтримка

При виникненні питань:
1. Перевірте [документацію](./TELEGRAM_BOT_SETUP.md)
2. Запустіть `npm run check` в папці server
3. Перевірте логи сервера

---

**Готово до роботи!** 🎉

Запустіть `start-all.bat` (Windows) або дотримуйтесь інструкцій у [QUICK_START.md](./QUICK_START.md)
