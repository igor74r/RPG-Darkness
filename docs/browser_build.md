# Браузерная сборка

В репозитории настроен экспорт Godot 4 в Web через GitHub Actions.

- Пресет экспорта: Web в export_presets.cfg.
- Workflow: .github/workflows/deploy-web.yml.
- При каждом push в main workflow собирает HTML5/WebAssembly-версию и публикует её в GitHub Pages.
- Ручной запуск доступен через Actions → Build and deploy web game → Run workflow.
- Адрес игры: https://igor74r.github.io/RPG-Darkness/

Первую публикацию нужно дождаться после успешного выполнения workflow. Если Pages ещё не активирован для репозитория, проверьте Settings → Pages и выберите GitHub Actions в качестве источника публикации.
