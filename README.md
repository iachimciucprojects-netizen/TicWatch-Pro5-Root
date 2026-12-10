# TicWatch Pro 5 — Root Journey

> **Прогресс за сегодня:** я получил полную власть над своими часами.
> TicWatch Pro 5 (`dace`, build 379, Wear OS 4) — **рут получен** через Magisk 28.1.

<video src="https://github.com/iachimciucprojects-netizen/TicWatch-Pro5-Root/raw/main/ticwatch-root-vertical.mp4" controls width="360"></video>

▶ **[Смотреть видео](https://github.com/iachimciucprojects-netizen/TicWatch-Pro5-Root/raw/main/ticwatch-root-vertical.mp4)** — вертикаль 1080×1920, 73 с, озвучка моим голосом.

## Как я к этому пришёл

Я начал с того, что делал **приложения** для этих часов — одно за другим. А потом понял,
что хочу владеть ими **полностью, до самого корня**. Получить root.

Но путь оказался долгим:

1. **Кабель.** Зарядная подставка TicWatch умеет только заряжать — данных по ней нет.
   Готового дата-кабеля нигде не продаётся, поэтому я **спаял свой** — из двух USB-кабелей,
   по проводку на каждый контакт пого-пинов. (Метод DIY-кабеля — спасибо *Mouhannad Sukkar / @TheUltimateOne*.)
2. **Разблокировка загрузчика.** Предупреждения, полный сброс — и часы по-настоящему в моих руках.
3. **Четыре попытки — четыре чёрных экрана.** Пропатченный Magisk образ не загружался. Bootloop за bootloop'ом.
4. **Разгадка.** Система внутри часов оказалась **32-битной** (`armeabi-v7a`, без arm64).
   Я всё время шил **не ту архитектуру** — 64-битные бинарники Magisk просто не запускались.
5. **Победа.** Собрал образ 32-битными бинарниками — и часы включились. Wear OS, и root внутри.

**Слава богу — получилось.** Теперь эти часы полностью мои.

## Рабочий рецепт (кратко)

- Устройство: TicWatch Pro 5 `dace`, build 379, Wear OS 4 / Android 13, **userspace armeabi-v7a (32-bit!)**.
- Root через **init_boot.img** (не boot.img), Magisk **28.1**.
- Ключ: патчить **32-битными (armeabi-v7a)** бинарниками из APK Magisk
  (`libmagiskboot.so`, `libmagiskinit.so`, `libmagisk.so`, `libinit-ld.so`).
  64-битные дают bootloop (нет `/system/bin/linker64`).
- Патч на самих часах:
  `KEEPVERITY=true KEEPFORCEENCRYPT=true PATCHVBMETAFLAG=false RECOVERYMODE=false BOOTMODE=true PREINITDEVICE=cache sh boot_patch.sh init_boot.img`
- Прошивка: `fastboot --disable-verity --disable-verification flash vbmeta vbmeta.img` (+ `vbmeta_system`),
  затем `fastboot flash init_boot new-boot.img`, reboot.
- Fastboot: зажать обе кнопки ~8 с. Прошивка — через самодельный дата-кабель.

## Благодарности

- DIY дата-кабель — метод *Mouhannad Sukkar (@TheUltimateOne)*, XDA.
- Сообщество XDA (ветка *Ticwatch 5 Pro Development/Hacking*), где выяснилось про 32-битную архитектуру.
- Magisk — *topjohnwu*.

---
*Серийный номер устройства на кадрах скрыт намеренно. Делайте такое только со своим устройством — разблокировка загрузчика стирает все данные и лишает гарантии.*
