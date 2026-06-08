# Як синхронізувати GitHub і Claude (щоб пушити зміни)

Зараз пуш блокується помилкою `403 Permission denied to zaborov21`.
Це означає, що **GitHub-застосунок Claude не має прав на запис** у репозиторій
`zaborov21/protyk`. Виправляється так.

## Варіант А — дати Claude доступ на запис (рекомендовано)

1. Відкрий **https://github.com/apps/claude** (GitHub App «Claude»).
2. Натисни **Configure** → обери акаунт `zaborov21`.
3. У розділі **Repository access** обери:
   - **Only select repositories** → додай `zaborov21/protyk`
   - або **All repositories**.
4. Переконайся, що в **Permissions** є **Contents: Read and write**
   та **Pull requests: Read and write**.
5. Збережи (**Save**).
6. У Claude Code на вебі (claude.ai/code) відкрий налаштування сесії/середовища
   і перевір, що репозиторій `zaborov21/protyk` підключений із доступом на запис.
7. Попроси Claude знову: «зроби git push». Тепер 403 зникне.

> Якщо репозиторій приватний — переконайся, що застосунок Claude має до нього
> доступ саме як до приватного (крок 3).

## Варіант Б — забрати зміни локально вручну (без прав на запис у Claude)

Поки Claude не може пушити, можна забрати гілку на свій Mac:

```bash
# клон репозиторію (якщо ще немає)
git clone https://github.com/zaborov21/protyk.git
cd protyk

# перемкнутися на гілку з прототипом
git fetch origin
git checkout claude/sharp-planck-98y8q8
```

Якщо гілки ще немає на GitHub (бо пуш не пройшов), спочатку треба виконати
**Варіант А**, щоб Claude залив гілку.

## Запуск прототипу в Xcode

```bash
open IronTrack/IronTrack.xcodeproj
```

1. Xcode 16+ (краще Xcode 26 для нативного Liquid Glass).
2. Вибери симулятор iPhone (наприклад, iPhone 16 Pro).
3. Натисни **⌘R** (Run).

Мінімальна версія — **iOS 17.0**. На iOS 26 таб-бар використовує справжній
`.glassEffect`, на iOS 17–25 — `.ultraThinMaterial` (fallback).

## Підказка про коміти

Щоб коміти показувалися як **Verified** і не відхилялися, автор має бути:

```bash
git config user.email noreply@anthropic.com
git config user.name  Claude
```
