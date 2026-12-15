# Inkwell

Graphite-black dark themes with a red (**Ember**) or green (**Moss**) accent.
The neutrals come from a black swirl wallpaper.

## Contents

| Folder | What it has |
|---|---|
| [`inkwell-theme/`](inkwell-theme/) | The Zed extension: 2 color themes and 2 icon themes. |
| [`windows-terminal/`](windows-terminal/) | 2 Windows Terminal color schemes and 2 window themes. |
| [`tools/`](tools/) | A script that sets the Zed editor font to Iosevka. |

## Zed

1. In Zed, run `zed: install dev extension`.
2. Select the `inkwell-theme` folder.
3. Run `theme selector: toggle` and select `Inkwell Ember` or `Inkwell Moss`.
4. Run `icon theme selector: toggle` and select `Inkwell Ember Icons` or `Inkwell Moss Icons`.

To change the colors, see [`inkwell-theme/README.md`](inkwell-theme/README.md).

## Windows Terminal

1. Run `windows-terminal/install.ps1`. It installs the color schemes as a fragment and does not change your `settings.json`.
2. Run `windows-terminal/install-theme.ps1`. It adds the window themes to your `settings.json` and makes a backup first.
3. Restart Windows Terminal.
4. In **Settings**, select the **Inkwell Ember** or **Inkwell Moss** color scheme for each profile.
5. Optional: in PowerShell 7, run `windows-terminal/install-profile.ps1`. It adds 1 setting to your `$PROFILE`. Then `ls` shows directories in sand (`#c2b4a3`) and not on a blue background.

## License

MIT. See [`inkwell-theme/LICENSE`](inkwell-theme/LICENSE).
