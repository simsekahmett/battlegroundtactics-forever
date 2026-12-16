local ADDON, ns = ...

-- A small window with one button per tactic of the current battleground.
--
-- The game does not let an addon post to chat by itself during a match, so
-- each button is a secure macro button: the click runs "/i ..." just like a
-- macro on the action bar. Secure buttons cannot be changed, shown or hidden
-- in combat, so those changes wait until the fight ends.

local PREFIX = '|cffffb020BGTactics:|r '
local WIDTH, BUTTON_HEIGHT, GAP, PAD = 250, 24, 4, 8
local CALLS = 4

local frame, title, hint, languageButton
local buttons, tabs = {}, {}
local shown        -- key of the battleground the window is laid out for
local current      -- key of the battleground the player is in
local pending      -- something to redo once combat ends

local function Print(text)
  DEFAULT_CHAT_FRAME:AddMessage(PREFIX .. text)
end

-- Returns whether the player is in a battleground, and its key if known
local function GetBattleground()
  local _, kind = IsInInstance()

  if kind ~= 'pvp' then
    return false
  end

  local name, _, _, _, _, _, _, instanceId = GetInstanceInfo()

  for _, key in ipairs(ns.ORDER) do
    local battleground = ns.BGS[key]

    for _, id in ipairs(battleground.ids) do
      if id == instanceId then
        return true, key
      end
    end

    if name and name:lower():find(battleground.match, 1, true) then
      return true, key
    end
  end

  return true
end

-- The side played in this match, which is not the character's own for a
-- mercenary
local function GetSide()
  local side = GetBattlefieldArenaFaction and GetBattlefieldArenaFaction()

  if GetBattleground() and (side == 0 or side == 1) then
    return side == 0 and 'Horde' or 'Alliance'
  end

  return UnitFactionGroup('player') == 'Horde' and 'Horde' or 'Alliance'
end

local function GetLines(call)
  local lines = call[BGTacticsDB.language] or call.en

  return lines[GetSide()] or lines
end

local function BuildMacro(call)
  local lines = {}

  for index, line in ipairs(GetLines(call)) do
    lines[index] = '/i ' .. line
  end

  return table.concat(lines, '\n')
end

------------------------------------------
-- Window
------------------------------------------

local function Refresh()
  if frame == nil then
    return
  end

  if InCombatLockdown() then
    pending = pending or true
    return
  end

  local battleground = ns.BGS[shown]
  local isInMatch = GetBattleground()

  title:SetText('BGTactics - ' .. battleground.name)
  languageButton:SetText(BGTacticsDB.language:upper())

  if isInMatch then
    hint:SetText('Clicks talk in instance chat (/i)')
  else
    hint:SetText('Preview: clicks are only shown to you')
  end

  for key, tab in pairs(tabs) do
    tab:SetEnabled(key ~= shown)
  end

  for index, button in ipairs(buttons) do
    local call = battleground.calls[index]

    button.call = call
    button:SetShown(call ~= nil)

    if call ~= nil then
      button:SetText(call.label[BGTacticsDB.language] or call.label.en)
      -- Outside a battleground /i has no one to reach, so nothing is sent
      -- there
      button:SetAttribute('type1', isInMatch and 'macro' or nil)
      button:SetAttribute('macrotext1', isInMatch and BuildMacro(call) or nil)
    end
  end
end

local function OnEnter(button)
  if button.call == nil then
    return
  end

  GameTooltip:SetOwner(button, 'ANCHOR_RIGHT')
  GameTooltip:SetText(button:GetText(), 1, 0.82, 0)

  for _, line in ipairs(GetLines(button.call)) do
    GameTooltip:AddLine(line, 1, 1, 1, true)
  end

  GameTooltip:Show()
end

local function CreateButton(parent, width, height, text, template)
  local button = CreateFrame('Button', nil, parent, template or 'UIPanelButtonTemplate')
  button:SetSize(width, height)
  button:SetText(text)
  return button
end

local function Build()
  if frame ~= nil then
    return
  end

  frame = CreateFrame('Frame', 'BGTacticsFrame', UIParent, BackdropTemplateMixin and 'BackdropTemplate')
  frame:SetSize(WIDTH, 96 + BUTTON_HEIGHT * CALLS + GAP * (CALLS - 1) + 10)
  frame:SetFrameStrata('MEDIUM')
  frame:SetClampedToScreen(true)
  frame:SetMovable(true)
  frame:EnableMouse(true)
  frame:RegisterForDrag('LeftButton')

  if frame.SetBackdrop then
    frame:SetBackdrop({
      bgFile = 'Interface\\Buttons\\WHITE8X8',
      edgeFile = 'Interface\\Tooltips\\UI-Tooltip-Border',
      edgeSize = 12,
      insets = { left = 3, right = 3, top = 3, bottom = 3 },
    })
    frame:SetBackdropColor(0.05, 0.05, 0.08, 0.9)
  end

  local position = BGTacticsDB.position

  if position then
    frame:SetPoint(position[1], UIParent, position[2], position[3], position[4])
  else
    frame:SetPoint('LEFT', UIParent, 'LEFT', 30, 80)
  end

  frame:SetScript('OnDragStart', function(self)
    if not InCombatLockdown() then
      self:StartMoving()
    end
  end)
  frame:SetScript('OnDragStop', function(self)
    self:StopMovingOrSizing()
    local point, _, relativePoint, x, y = self:GetPoint()
    BGTacticsDB.position = { point, relativePoint, x, y }
  end)

  title = frame:CreateFontString(nil, 'OVERLAY', 'GameFontNormal')
  title:SetPoint('TOPLEFT', PAD, -PAD - 2)

  local close = CreateButton(frame, 22, 20, 'x')
  close:SetPoint('TOPRIGHT', -PAD + 2, -PAD + 2)
  close:SetScript('OnClick', function()
    ns.Hide()
  end)

  languageButton = CreateButton(frame, 34, 20, '')
  languageButton:SetPoint('RIGHT', close, 'LEFT', -2, 0)
  languageButton:SetScript('OnClick', function()
    ns.SetLanguage(BGTacticsDB.language == 'en' and 'tr' or 'en')
  end)

  local tabWidth = (WIDTH - 2 * PAD - 3 * GAP) / #ns.ORDER

  for index, key in ipairs(ns.ORDER) do
    local tab = CreateButton(frame, tabWidth, 20, ns.BGS[key].short)
    tab:SetPoint('TOPLEFT', PAD + (index - 1) * (tabWidth + GAP), -34)
    tab:SetScript('OnClick', function()
      if InCombatLockdown() then
        Print('Cannot switch in combat.')
        return
      end

      shown = key
      Refresh()
    end)
    tabs[key] = tab
  end

  hint = frame:CreateFontString(nil, 'OVERLAY', 'GameFontHighlightSmall')
  hint:SetPoint('TOPLEFT', PAD, -60)

  for index = 1, CALLS do
    local button = CreateButton(frame, WIDTH - 2 * PAD, index == 1 and BUTTON_HEIGHT + 10 or BUTTON_HEIGHT, '',
      'SecureActionButtonTemplate, UIPanelButtonTemplate')

    if index == 1 then
      button:SetPoint('TOPLEFT', PAD, -76)
    else
      button:SetPoint('TOPLEFT', buttons[index - 1], 'BOTTOMLEFT', 0, -GAP)
    end

    -- The game acts on the press or on the release, by a setting of the player
    button:RegisterForClicks('AnyUp', 'AnyDown')
    button:SetScript('OnEnter', OnEnter)
    button:SetScript('OnLeave', function()
      GameTooltip:Hide()
    end)
    button:HookScript('PostClick', function(self, mouseButton, isDown)
      if isDown or mouseButton ~= 'LeftButton' or GetBattleground() then
        return
      end

      for _, line in ipairs(GetLines(self.call)) do
        Print(line)
      end
    end)
    buttons[index] = button
  end

  frame:Hide()
end

------------------------------------------
-- Commands and events
------------------------------------------

function ns.Show()
  if InCombatLockdown() then
    Print('The window opens when combat ends.')
    pending = 'show'
    return
  end

  Build()
  shown = shown or current or ns.ORDER[1]
  Refresh()
  frame:Show()
end

function ns.Hide()
  if InCombatLockdown() then
    Print('The window closes when combat ends.')
    pending = 'hide'
    return
  end

  if frame ~= nil then
    frame:Hide()
  end
end

function ns.SetLanguage(language)
  BGTacticsDB.language = language
  Print('Announcements in ' .. (language == 'tr' and 'Turkish.' or 'English.'))
  Refresh()
end

-- Opens the window on entering a battleground, and closes it on leaving
local function CheckZone()
  local isInMatch, key = GetBattleground()

  if isInMatch and key ~= nil and key ~= current then
    current, shown = key, key
    ns.Show()
  elseif not isInMatch and current ~= nil then
    current = nil
    ns.Hide()
  else
    Refresh()
  end
end

SLASH_BGTACTICS1 = '/bgt'
SLASH_BGTACTICS2 = '/bgtactics'
SlashCmdList.BGTACTICS = function(input)
  local command = (input or ''):lower():match('^%s*(.-)%s*$')

  if command == 'tr' or command == 'en' then
    ns.SetLanguage(command)
  elseif ns.BGS[command] then
    shown = command
    ns.Show()
  elseif command == 'reset' then
    BGTacticsDB.position = nil

    if frame ~= nil and not InCombatLockdown() then
      frame:ClearAllPoints()
      frame:SetPoint('LEFT', UIParent, 'LEFT', 30, 80)
    end
  elseif command ~= '' then
    Print('/bgt (open or close), /bgt wsg|ab|dsi|av, /bgt tr|en, /bgt reset')
  elseif frame ~= nil and frame:IsShown() then
    ns.Hide()
  else
    ns.Show()
  end
end

local events = CreateFrame('Frame')

for _, event in ipairs({
  'ADDON_LOADED', 'PLAYER_ENTERING_WORLD', 'ZONE_CHANGED_NEW_AREA',
  'PLAYER_REGEN_ENABLED',
}) do
  events:RegisterEvent(event)
end

events:SetScript('OnEvent', function(_, event, name)
  if event == 'ADDON_LOADED' then
    if name == ADDON then
      BGTacticsDB = BGTacticsDB or {}
      BGTacticsDB.language = BGTacticsDB.language or 'en'
    end
  elseif BGTacticsDB == nil then
    return
  elseif event == 'PLAYER_ENTERING_WORLD' or event == 'ZONE_CHANGED_NEW_AREA' then
    CheckZone()
  elseif event == 'PLAYER_REGEN_ENABLED' then
    local action = pending
    pending = nil

    if action == 'show' then
      ns.Show()
    elseif action == 'hide' then
      ns.Hide()
    elseif action then
      Refresh()
    end
  end
end)
