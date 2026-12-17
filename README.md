# Titan Shift — Eren Enhanced

Unofficial, single-player source fork by aries584, based on [vantastepping's Titan Shift 1.1.4](https://github.com/vantastepping/titan-shift).
This branch combines four experiments. The original author's [Nexus page](https://www.nexusmods.com/attackontitan3/mods/24) hosts the official downloads. This fork does not distribute a compiled plugin or a recording.

| Feature branch | Changes in the combined build |
| --- | --- |
| [Thunder](https://github.com/aries584/titan-shift/tree/eren/thunder) | Plays an optional local WAV when the Scout bites their hand or starts a transformation without a bite. |
| [Berserk](https://github.com/aries584/titan-shift/tree/eren/berserk) | Requests the native appearance seen in Soldier's Dance for player Eren. |
| [Eyes](https://github.com/aries584/titan-shift/tree/eren/eyes) | Roaring gives Eren green eyes for 55 seconds followed by a five-second fade. A new roar restarts the timer. Berserk cyan takes priority. |
| [Combat](https://github.com/aries584/titan-shift/tree/eren/combat) | Eren takes full damage. From full health, small regular Titans take one attack, large ones usually three, and shifters or elites usually ten. |

Each feature branch starts from upstream 9a3a287. Choose eren-enhanced for all features together. The branches are independent review candidates. The combined branch already includes their changes.

## Building the combined branch

On Windows x64 with MSYS2 CLANG64, clang++ and windres, run `./build-asi.ps1` from PowerShell. The script expects MSYS2 under `C:\msys64`. Back up your original Mod Loader installation of Titan Shift 1.1.4 before replacing `plugins/TitanShift.asi` with your local build. Keep the original INI and pace.bin. Avoid duplicate plugin copies.

To enable custom audio, provide your own licensed `TitanShift/Thunder.wav` beside TitanShift.ini. Use 16-bit PCM with a standard 44-byte WAV header under 8 MB. Set PlainTransform=0. Windows controls sound playback separately from the game's SFX slider.

Optional defaults for the existing [TitanShift] section

```ini
ThunderSound=1
ThunderVolume=18
BerserkCracks=1
BerserkEyes=1
Health=1
ErenLargeHits=3
ErenBossHits=10
ErenRegen=0.25
ErenContactPercent=8
```

The regeneration setting is percent of full health per second after six seconds without a hit. The contact setting applies when a hit registers without visible HP loss after 180 ms. This fallback has a 1.2-second cooldown. Combat tuning is experimental and can interact with scripted encounters.

## Review notes

The eye glow is an experimental screen overlay. It can show through hair or geometry and differs from the upstream preference for in-world effects. The model reader skips missing or unreadable data. The native skin depends on the game build and available resources.

The combined source compiled with Clang on Windows. Local tests covered simulated combat, eye timing and pose read failures. The individual branches compiled using the same toolchain with a local Clang intrinsic declaration. These new commits have not been playtested or verified with Visual Studio. Earlier combined builds were tried in single-player. The changes were developed with OpenAI Codex under player direction. The original MIT notice and upstream documentation follow.

---

# Titan Shift: play as the shifters

A mod for A.O.T. 3 / Attack on Titan 3 that lets you transform into the Titan shifters, with their own moves,
animations, camera scene and lightning. It is now open source.

**Just want to play?** Get the ready-made download here:
https://www.nexusmods.com/attackontitan3/mods/24

## Change it yourself

Make every change you could ever want. If something bothers you, tell your AI coding assistant what the problem is,
let it fix it, try it in your game, and send the fix back. When it is approved, everyone gets it in the next release.

1. Press **Fork** at the top of this page (this makes your own copy).
2. Open your copy in an AI coding tool, for example Claude Code. The file [AGENTS.md](AGENTS.md) tells it how the
   project works.
3. Say what is wrong or what you want. For example: *"The Armored Titan's punch reaches too far."*
4. Build it and try it in your game.
5. Open a **pull request**. The maintainer looks at it and approves it, asks for changes or says no.

You can't code and don't want to? Open an **Issue** and describe the problem. Someone else can pick it up.
What is already known to be broken: [KNOWN_ISSUES.md](KNOWN_ISSUES.md).

## Build

You need:
- Windows, and your own copy of the game (no game files are included here)
- [Visual Studio 2022 Build Tools](https://visualstudio.microsoft.com/downloads/) (free) with
  **Desktop development with C++**

```powershell
powershell -ExecutionPolicy Bypass -File release.ps1
```

This makes `release\dinput8.dll`. To try it: close the game, put `dinput8.dll` next to `AOT3.exe`, make a folder
`TitanShift` next to it and copy `pace.bin` into that folder. Then start the game.

**Back up your save first.** If you already have a `dinput8.dll` there from another mod, do not overwrite it: rename
the new file to `TitanShift.asi` and use a mod loader.

For quicker work without restarting the game, see "Development build" in [AGENTS.md](AGENTS.md).

## Stay safe

- Download finished builds only from the Nexus page above. A DLL can do anything on your PC, so don't run one that
  someone else sends you. Build it yourself from code you can read.
- Single player only. Do not use it online.

## Licence and credits

The code of this mod is under the [MIT licence](LICENSE): use it, change it, share it, keep the licence notice.

This is free, unofficial fan work. It is not connected to or approved by Koei Tecmo, Kodansha or anyone else who owns
rights in the game or the series. It contains no game files, and the licence covers only this code.

The code was written by an AI (Claude) to the ideas, wishes and play tests of vantastepping.
