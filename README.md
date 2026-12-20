# NeSpat – keep your Mac awake with the lid closed

NeSpat adds a **Keep Awake** switch to Control Center on macOS. With it on, your MacBook does not go to sleep when you close the lid. Switch it off and the Mac sleeps as usual.

It is made for anyone who needs the Mac to keep working with the lid closed. [Jump to the install steps](#install).

*Русская версия ниже.*

## Why

A MacBook goes to sleep when you close the lid, unless an external display is connected. `caffeinate` and most "keep awake" apps only stop sleep caused by inactivity, so they do not help here.

The command `sudo pmset -a disablesleep 1` does keep the Mac awake with the lid closed. It asks for a password every time, and it is easy to forget to turn it back off. NeSpat gives you the same command as a switch in Control Center that always shows whether it is on.

## What you get

- A **Keep Awake** switch in Control Center.
- It shows whether the mode is on or off.
- No password on each tap.
- It stays on until you switch it off.

## What you need

- macOS 26 (Tahoe) or later, because third-party Control Center switches appeared in that version. Tested on macOS 27 with Apple Silicon. Intel is untested.
- Xcode with your Apple ID added. A free Apple ID is enough.
- [XcodeGen](https://github.com/yonaskolb/XcodeGen), installed with `brew install xcodegen`.

There is no ready-made download. The switch has to be signed with your own Apple team, so you build the app yourself. It takes about five minutes.

## Install

1. Open Xcode, go to Settings, then Accounts, and add your Apple ID. Click Manage Certificates, press the plus button and choose Apple Development.
2. Find your team ID, a code of 10 characters. Run this command and take the value after `OU=`.
   ```
   security find-certificate -c "Apple Development" -p | openssl x509 -noout -subject
   ```
3. Build and install the app.
   ```
   git clone https://github.com/aztarazi/nespat.git
   cd nespat
   DEVELOPMENT_TEAM=YOURTEAMID ./scripts/build.sh
   ```
   macOS may ask for permission to use the signing key. Enter your Mac password and choose Always Allow.
4. Allow the two `pmset` commands without a password. This asks for your password once.
   ```
   ./scripts/install-sudoers.sh
   ```
5. Open Control Center, choose Edit Controls and add Keep Awake.

## Install with AI

You can give this repository to an AI coding agent such as Claude Code, Codex or Cursor. Two things stay with you. You install Xcode and sign in with your Apple ID, and you type your Mac password when it is requested.

Then give the agent something like this:

```
Clone https://github.com/aztarazi/nespat and install it on my Mac following the README.
Find my Apple team ID, run scripts/build.sh with it, then scripts/install-sudoers.sh.
Tell me when I need to type my password, and explain how to add the Keep Awake control.
```

Read `scripts/install-sudoers.sh` yourself before it runs, because it changes a system file.

## Use

Tap **Keep Awake** in Control Center. While it is lit, your Mac will not sleep with the lid closed. Tap it again to turn it off.

## How it works

1. The switch opens the address `nespat://on` or `nespat://off`.
2. The background app NeSpat receives it and runs `sudo -n /usr/bin/pmset -a disablesleep 1`, or `0` to turn it off.
3. The rule in `/etc/sudoers.d/nespat` lets your user run exactly those two commands without a password.
4. The switch reads `SleepDisabled` from the system to show the real state.

## Safety

- Turn it off when you finish. There is no timer.
- The sudoers rule covers only the two commands above, but it is still a change to your system.

## Uninstall

```
./scripts/uninstall.sh
```

## FAQ

**Does it work on battery?** Yes, but the battery drains faster and the Mac gets warm.

**The switch does not appear.** Open `~/Applications/NeSpat.app` once, then look in Control Center under Edit Controls.

**The switch does nothing.** Check that the file `/etc/sudoers.d/nespat` exists (run `./scripts/install-sudoers.sh`) and that NeSpat is running.

## License

MIT, see [LICENSE](LICENSE).

---

# NeSpat – Mac не засыпает при закрытой крышке

NeSpat добавляет в Пункт управления macOS переключатель **Keep Awake**. Когда он включен, MacBook не засыпает при закрытой крышке. Выключил – Mac снова засыпает как обычно.

Подходит всем, кому нужно, чтобы Mac продолжал работать с закрытой крышкой. [Перейти к установке](#установка).

## Зачем

MacBook засыпает при закрытии крышки, если к нему не подключен внешний монитор. `caffeinate` и большинство программ «не засыпать» защищают только от сна по бездействию, поэтому тут не помогают.

Команда `sudo pmset -a disablesleep 1` держит Mac включенным и с закрытой крышкой. Она каждый раз просит пароль, и ее легко забыть отменить. NeSpat дает ту же команду в виде переключателя в Пункте управления, который всегда показывает, включен ли режим.

## Что получаешь

- Переключатель **Keep Awake** в Пункте управления.
- Он показывает, включен режим или выключен.
- Пароль при каждом нажатии не нужен.
- Режим работает, пока ты его не выключишь.

## Что нужно

- macOS 26 (Tahoe) или новее, потому что сторонние переключатели Пункта управления появились в этой версии. Проверено на macOS 27 с чипом Apple Silicon. На Intel не проверялось.
- Xcode с добавленным Apple ID. Хватит бесплатного.
- [XcodeGen](https://github.com/yonaskolb/XcodeGen), ставится командой `brew install xcodegen`.

Готового файла для скачивания нет. Переключатель должен быть подписан твоей командой Apple, поэтому приложение ты собираешь сам. Это занимает около пяти минут.

## Установка

1. Открой Xcode, зайди в Settings, затем в Accounts и добавь свой Apple ID. Нажми Manage Certificates, кнопку «плюс» и выбери Apple Development.
2. Узнай свой team ID, код из 10 символов. Выполни команду и возьми значение после `OU=`.
   ```
   security find-certificate -c "Apple Development" -p | openssl x509 -noout -subject
   ```
3. Собери и установи приложение.
   ```
   git clone https://github.com/aztarazi/nespat.git
   cd nespat
   DEVELOPMENT_TEAM=ТВОЙ_TEAM_ID ./scripts/build.sh
   ```
   macOS может спросить разрешение использовать ключ подписи. Введи пароль от Mac и выбери «Всегда разрешать».
4. Разреши две команды `pmset` без пароля. Пароль спросят один раз.
   ```
   ./scripts/install-sudoers.sh
   ```
5. Открой Пункт управления, выбери «Изменить элементы управления» и добавь Keep Awake.

## Установка с помощью искусственного интеллекта

Репозиторий можно отдать ИИ-агенту, например Claude Code, Codex или Cursor. За тобой остаются два шага. Ты ставишь Xcode и входишь в него под своим Apple ID, а еще вводишь пароль от Mac, когда его попросят.

Дальше дай агенту примерно такой текст:

```
Склонируй https://github.com/aztarazi/nespat и установи на мой Mac по README.
Найди мой Apple team ID, запусти scripts/build.sh с ним, потом scripts/install-sudoers.sh.
Скажи, когда мне нужно ввести пароль, и объясни, как добавить переключатель Keep Awake.
```

Файл `scripts/install-sudoers.sh` прочитай сам до запуска, потому что он меняет системный файл.

## Как пользоваться

Нажми **Keep Awake** в Пункте управления. Пока переключатель горит, Mac не уснет с закрытой крышкой. Нажми еще раз, чтобы выключить.

## Как это работает

1. Переключатель открывает адрес `nespat://on` или `nespat://off`.
2. Фоновое приложение NeSpat принимает его и выполняет `sudo -n /usr/bin/pmset -a disablesleep 1`, а для выключения `0`.
3. Правило в `/etc/sudoers.d/nespat` разрешает твоему пользователю ровно эти две команды без пароля.
4. Переключатель читает `SleepDisabled` из системы и показывает настоящее состояние.

## Безопасность

- Выключай режим, когда закончил. Таймера нет.
- Правило sudoers покрывает только две команды выше, но это все равно изменение системы.

## Удаление

```
./scripts/uninstall.sh
```

## Частые вопросы

**Работает ли от батареи?** Да, но батарея разряжается быстрее, и Mac нагревается.

**Переключатель не появляется.** Один раз открой `~/Applications/NeSpat.app`, потом посмотри в Пункте управления в разделе «Изменить элементы управления».

**Переключатель ничего не делает.** Проверь, что есть файл `/etc/sudoers.d/nespat` (запусти `./scripts/install-sudoers.sh`) и что NeSpat запущен.

## Лицензия

MIT, см. [LICENSE](LICENSE).
