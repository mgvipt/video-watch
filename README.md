# video-watch

A Claude skill that watches a video for you. Send Claude a link to an Instagram Reel, TikTok, YouTube video or Short, or a local file. Claude breaks it down: what is on screen, how it is edited, technical quality, the speech with timecodes, the hook, and how to make a similar one. It can also turn a tutorial video into a ready-made skill.

It is free and runs on your own computer. You don't need any API keys, and your videos never leave your machine.

[Русский ниже ↓](#русский)

## Install

**Claude app (Mac/Windows) or claude.ai**
1. Download [`video-watch.zip`](video-watch.zip).
2. Open Customize → Skills (older versions: Settings → Capabilities → Skills).
3. Click «+» → Upload skill and choose the zip, then switch the skill on.

**Claude Code (terminal)**
```bash
git clone https://github.com/mgvipt/video-watch.git
cp -r video-watch/video-watch ~/.claude/skills/
```

## Where it works
The skill runs local programs, so it works fully in the **Code** tab of the Claude desktop app and in Claude Code. A regular claude.ai chat usually can't download the video, because ffmpeg and Instagram access aren't available there.

## First run
Say "watch this video" and paste a link. Claude checks what's missing and asks before installing it:
- ffmpeg and yt-dlp (via Homebrew on macOS);
- a speech model of about 550 MB. Use `turbo` for any language other than English.

Without a speech model the skill still reports on frames, cuts and quality, but you get no transcript.

## When YouTube blocks the download
YouTube often replies "Sign in to confirm you're not a bot". The skill handles it on its own: it uses the newest yt-dlp it can find, solves YouTube's JS check (needs `deno`, installed on first run) and retries with other YouTube clients. If that is not enough, Claude asks before using your browser's YouTube login (`--cookies-from-browser chrome`, the signed-in profile is found automatically). Last resort without downloading: Claude opens the video in your browser, reads the captions with timecodes and takes screenshots of key moments.

## What you can ask
| Say | You get |
|---|---|
| "watch this reel" | topic, hook, visual, edit, quality, why it worked |
| "how is this edited?" | number of cuts, shot length, which words the picture changes on |
| "make one like this about <my topic>" | a second-by-second plan for your own video |
| "make a skill from this video" | a skill folder with a `SKILL.md` built from the method in the video, plus a zip |

## What's inside
- `video-watch/SKILL.md`: instructions for Claude
- `video-watch/scripts/watch.py`: the video analysis (standard-library Python only)
- `video-watch/scripts/setup.sh`: checks for the programs and installs them

The frame-selection ideas come from [bradautomates/claude-video](https://github.com/bradautomates/claude-video) (MIT). The code here is independent. Licence: MIT.

## Author
Made by **Oleh** · Instagram [@krijevskhi.ai](https://www.instagram.com/krijevskhi.ai/) · Telegram: <!-- TELEGRAM_LINK --> coming soon

There I show how I use Claude and AI in a real business. If the skill helped you, tag me in a story.

---

## Русский

Скил для Claude, который смотрит видео. Дайте Claude ссылку на рилс в Instagram, TikTok, YouTube или Shorts либо файл с компьютера. Он разберёт ролик: что в кадре, как смонтировано, качество, текст речи с таймкодами и хук, а потом подскажет, как снять похожий. А ещё может превратить обучающее видео в готовый скил.

Скил бесплатный и всё считает у вас на компьютере. Ключи не нужны, видео никуда не отправляются.

**Установка в приложении Claude или на claude.ai.** Скачайте [`video-watch.zip`](video-watch.zip). Дальше Customize → Skills → «+» → Upload skill, выберите архив и включите скил.

**Установка в Claude Code.** Скопируйте папку `video-watch` в `~/.claude/skills/`.

**Где работает.** Полностью — во вкладке **Code** приложения Claude и в Claude Code. В обычном чате claude.ai видео обычно не скачивается.

**Первый запуск.** Напишите «посмотри это видео» и дайте ссылку. Claude проверит, каких программ не хватает, и спросит разрешения поставить ffmpeg, yt-dlp и модель речи примерно на 550 МБ. Для русского и украинского нужна модель turbo.

**Если YouTube не даёт скачать** («Sign in to confirm you're not a bot»). Скил справляется сам: берёт самую свежую версию yt-dlp, решает проверку YouTube (нужен `deno`, ставится при первом запуске) и пробует другие варианты входа в YouTube. Если и этого мало, Claude спросит разрешения взять ваш вход в YouTube из браузера, профиль со входом найдёт сам. Последний вариант без скачивания: Claude откроет ролик в вашем браузере, прочитает субтитры с таймкодами и снимет кадры ключевых моментов.

**Скил из видео.** Напишите «сделай скил из этого видео». Claude досмотрит ролик до конца и выпишет шаги, команды и правила с таймкодами. Из этого он соберёт папку с `SKILL.md` и zip-архив, который можно сразу загрузить в Claude. Если какой-то шаг в ролике не показан, Claude пометит его как пробел и не станет его придумывать.

**Автор:** Олег · Instagram [@krijevskhi.ai](https://www.instagram.com/krijevskhi.ai/) · Telegram: <!-- TELEGRAM_LINK --> скоро
