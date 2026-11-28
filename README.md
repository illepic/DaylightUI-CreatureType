# Creature Type (DaylightUI Plugin)

See at a glance what your target is. Creature Type adds one extra text to Daylight UI's unit frames: a mob's creature type (Demon, Undead, Beast, Elemental...) or a player's race.

Made for spells that only work on some types, like a paladin's Exorcism on Demons and Undead.

## Show it

1. Type `/dui` and open **Unit Frames > Target**.
2. Turn on **Design mode**, click **Add piece**, and add an extra text.
3. In that text's card, set **Extra text: first part** to **Creature type or race**.
4. Drag it on the preview to where you want it, or pick a **Position**.

It works on the Focus, Party and Raid frames too, the same way.

## Choose what shows

On the same Target page, on the **Text** tab, the **Creature type** group (From Creature Type) has a switch for each type and one for players' race. Turn off the ones you don't care about. For example, leave only Demon and Undead on and the text only appears when Exorcism works.

## Notes

- Needs [Daylight UI](https://daylightui.com). Without it, this addon does nothing.
- Uses only Daylight UI's public API for plugins.
- Works in every client language: types are recognized by the game's own type number, and the text shows the name in your language.
- Daylight UI lists it under **General > Plugins**, with a switch to turn it off.

## Licence

Copyright (C) 2026 Garreth Stonecrash. GPL-3.0-or-later. See [LICENSE](LICENSE).
