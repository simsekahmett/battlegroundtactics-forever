# Battleground Tactics Forever

<p align="center"><img src="Media/logo-400.png" alt="Battleground Tactics Forever logo" width="200"></p>

A World of Warcraft Forever addon (Interface 16001). One click posts a battleground tactic to instance chat: Warsong Gulch, Arathi Basin, Darkspear Islands and Alterac Valley, in English or Turkish.

<p align="center"><img src="Media/Screenshots/window.png" alt="The tactics window in Warsong Gulch"></p>

## Commands
- `/bgt` or `/bgtactics`: open or close the window
- `/bgt wsg|ab|dsi|av`: open a specific battleground
- `/bgt tr|en`: announcement language
- `/bgt reset`: reset the window position

## Editing the tactics
The texts are in `Tactics.lua`. Each button is sent as one macro, which the game cuts at 255 bytes, including 4 bytes per line. Turkish letters take 2 bytes.

## Install
Copy this folder to `World of Warcraft\_forever_\Interface\AddOns\BGTactics`.

## Releasing
Push a tag: `git tag v1.0.0` then `git push origin v1.0.0`. GitHub Actions builds the zip and uploads it to CurseForge project 1880095 and to GitHub Releases, using the repository secret `CF_API_TOKEN`. A manual run of the workflow only builds the zip.
