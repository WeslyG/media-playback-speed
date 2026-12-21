# Media Playback Speed

[English](README.en.md)

Расширение для настольного Firefox и браузеров на базе Chromium, которое меняет скорость HTML5-видео и аудио на текущей вкладке. Ускоряйте длинные записи или замедляйте видео, чтобы разобрать детали. Выберите готовую скорость в меню расширения или меняйте её горячими клавишами прямо во время просмотра. Значок на панели браузера показывает текущую скорость, когда она отличается от 1×.

![Меню расширения после установки скорости 1,7×](store/playback-faster.png)

## Установка

### Chromium

[Установить из Chrome Web Store](https://chromewebstore.google.com/detail/media-playback-speed/nogakpkmohhjejmlaeneehgchaghpbbn)

Скачайте `media-playback-speed-<версия>.zip` из [релизов GitHub](https://github.com/WeslyG/media-playback-speed/releases), распакуйте его и загрузите папку с `manifest.json` через **Загрузить распакованное расширение** в режиме разработчика на странице `chrome://extensions`.

### Firefox для компьютеров (142+)

Для временной установки соберите Firefox ZIP по инструкции ниже или скачайте артефакт `extension-firefox` из [GitHub Actions](https://github.com/WeslyG/media-playback-speed/actions/workflows/release.yml) и распакуйте внешний архив. Откройте `about:debugging#/runtime/this-firefox`, нажмите **Загрузить временное дополнение** и выберите `media-playback-speed-firefox-<версия>.zip`. Расширение останется активным до перезапуска Firefox. Для постоянной установки нужна подпись Mozilla.

## Управление

- В меню расширения есть готовые скорости от 0,5× до 10× и кнопка сброса на 1×.
- **Alt + Shift + ← / →** уменьшает или увеличивает скорость на 0,1×.
- **Alt + Shift + ↓ / ↑** уменьшает или увеличивает скорость на 1×.
- Расширение поддерживает HTML5-плееры в доступных вложенных фреймах, в том числе плееры с открытым Shadow DOM.

## Разработка и сборка

Основной путь — Linux, в том числе WSL. Нужны Node.js 24, npm и `zip`. В VS Code с расширением Dev Containers можно открыть проект через **Reopen in Container**. Контейнер установит инструменты и зависимости, а браузер может работать на хосте.

```bash
npm ci
npm run lint
npm run build
npm run build:firefox
npm run lint:firefox
```

Обе сборки используют общий код из `extension/`. Команда `npm run build` создаёт `dist/media-playback-speed-<версия>.zip` для Chromium. Для разработки в Chromium можно загрузить папку `extension/` напрямую.

Команда `npm run build:firefox` создаёт `dist/media-playback-speed-firefox-<версия>.zip` с фоновыми скриптами Firefox. После изменений пересоберите ZIP и перезагрузите дополнение. Команда `npm run lint:firefox` проверяет готовый архив через `web-ext lint`. При выпуске новой версии обновите `extension/manifest.json`, `package.json` и `package-lock.json` вместе.

GitHub Actions запускает Oxlint, собирает оба ZIP и проверяет сборку Firefox при каждом push в `main` и в pull request. Тег `v<версия>` публикует оба ZIP в GitHub Releases после успешных проверок и сверки версии с манифестом.

Состояние плеера обрабатывается локально. [Политика конфиденциальности](store/PRIVACY.md) · [История изменений](CHANGELOG.md)
