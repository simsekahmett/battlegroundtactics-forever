# CurseForge texts

## Summary

One click posts your battleground tactic to instance chat. WSG, AB, Darkspear Islands and AV, in English or Turkish.

## Description

# Battleground Tactics Forever

![The tactics window in Warsong Gulch](https://raw.githubusercontent.com/simsekahmett/battlegroundtactics-forever/main/Media/Screenshots/window.png)

**Lead your battleground without typing.** Battleground Tactics Forever is a small window with one button per tactic. Click a button and the call goes to instance chat, ready for your whole team to read.

It is made for World of Warcraft Forever.

---

## Features

- **Opens by itself.** The window appears when you enter a battleground, already set to that map, and closes when you leave.
- **Opening plan.** One big button posts the starting plan: who goes where, what to hold and what to avoid.
- **Calls for the rest of the match.** Three more buttons per map for the moments that matter.
- **Faction aware.** Alterac Valley and Arathi Basin plans follow the side you are playing in that match, also as a mercenary.
- **Read before you send.** Point at a button to see the exact text.
- **Preview anywhere.** Outside a battleground, clicks are only printed to your own chat.
- **English and Turkish.** Switch the announcement language with the EN / TR button.
- **Movable.** Drag the window where you like; it stays there.
- **Lightweight.** No libraries, no setup.

## Battlegrounds

| Map | Buttons |
|---|---|
| Warsong Gulch | Opening plan, Kill enemy FC, Protect our FC, Defend flag room |
| Arathi Basin | Opening plan, Hold 3 bases, Watch and call, Hit the weak base |
| Darkspear Islands | Opening plan, Get the flag, Kill their carrier, Defend bases |
| Alterac Valley | Opening plan, Guard the towers, Back to defense, Kill the General |

## Commands

| Command | What it does |
|---|---|
| `/bgt` | Open or close the window |
| `/bgt wsg`, `/bgt ab`, `/bgt dsi`, `/bgt av` | Open a specific battleground |
| `/bgt en`, `/bgt tr` | Set the announcement language |
| `/bgt reset` | Reset the window position |

`/bgtactics` works too.

## Good to know

- The addon never posts by itself. Every message is sent by your click.
- The game does not let addons change these buttons in combat, so opening, closing and switching maps wait until the fight ends.

## Feedback

Have a better tactic for a map? Open an issue on [GitHub](https://github.com/simsekahmett/battlegroundtactics-forever).
