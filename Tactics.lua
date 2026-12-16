local _, ns = ...

-- The announcement texts. Change them as you like, then type /reload in game.
--
-- Each button is sent as one macro, which the game cuts at 255 bytes, including
-- 4 bytes per line (/i + new line).
--
-- The button with the id 'open' is the plan for the start of the match. A list
-- of lines is the same for both sides; where it differs by side, write
-- { Alliance = {...}, Horde = {...} }.

ns.ORDER = { 'wsg', 'ab', 'dsi', 'av' }

ns.BGS = {
  ------------------------------------------------------------------
  wsg = {
    name = 'Warsong Gulch', short = 'WSG', ids = { 489, 2106 }, match = 'warsong',
    calls = {
      { id = 'open', label = 'OPENING PLAN',
        lines = {
          'WSG: 1 flag carrier + 2 healers, 3 defend, rest escort and push.',
          'Do NOT fight mid. Grab the flag and run it home.',
          'Call the enemy carrier. Kill their FC = we cap.',
        },
      },
      { id = 'efc', label = 'Kill enemy FC',
        lines = { 'ALL on the enemy flag carrier! Get our flag back, slow and stun.' },
      },
      { id = 'fc', label = 'Protect our FC',
        lines = { 'Protect OUR flag carrier: heal, peel, stay with the FC.' },
      },
      { id = 'def', label = 'Defend flag room',
        lines = { 'Defense stay in our flag room. Slow and stun whoever grabs it.' },
      },
    },
  },
  ------------------------------------------------------------------
  ab = {
    name = 'Arathi Basin', short = 'AB', ids = { 529, 2107 }, match = 'arathi',
    calls = {
      { id = 'open', label = 'OPENING PLAN',
        lines = {
          Alliance = {
            'AB: 2 Stables, 3 Lumber Mill, rest Blacksmith.',
            'Hold 3 bases = win. 2 guards per base, stay at the flag.',
            'No road fights. Call INC + number.',
          },
          Horde = {
            'AB: 2 Farm, 3 Lumber Mill, rest Blacksmith.',
            'Hold 3 bases = win. 2 guards per base, stay at the flag.',
            'No road fights. Call INC + number.',
          },
        },
      },
      { id = 'hold', label = 'Hold 3 bases',
        lines = { 'We have 3 bases. DEFEND them, do not push a 4th!' },
      },
      { id = 'inc', label = 'Watch and call',
        lines = { 'Defenders: call INC early with number. Keep hitting the capper.' },
      },
      { id = 'switch', label = 'Hit the weak base',
        lines = { 'Do not zerg a defended base. Take the empty one.' },
      },
    },
  },
  ------------------------------------------------------------------
  dsi = {
    name = 'Darkspear Islands', short = 'DSI', ids = {}, match = 'darkspear',
    calls = {
      { id = 'open', label = 'OPENING PLAN',
        lines = {
          'DSI: Group 1 + 2 go Ship, Group 3 go Tower.',
          'Hold bases, 2 guards on each. Bases > kills.',
          'Flag only to OUR base. Careful: water kills.',
        },
      },
      { id = 'flag', label = 'Get the flag',
        lines = { 'Flag is up: group mid, escort the carrier to our safest base.' },
      },
      { id = 'stop', label = 'Kill their carrier',
        lines = { 'Kill the enemy flag carrier NOW! Knock them in the water.' },
      },
      { id = 'hold', label = 'Defend bases',
        lines = { 'Hold our bases! Rotate to the attacked one, do not chase kills.' },
      },
    },
  },
  ------------------------------------------------------------------
  av = {
    name = 'Alterac Valley', short = 'AV', ids = { 30, 2197 }, match = 'alterac',
    calls = {
      { id = 'open', label = 'OPENING PLAN',
        lines = {
          Alliance = {
            'AV: skip mid fight, run south. ~8 stay on defense.',
            'Cap Iceblood GY, burn IB Tower + Tower Point, then FW towers.',
            '2-3 guard each tower. 4 towers down = Drek.',
          },
          Horde = {
            'AV: skip mid fight, run north. ~8 stay on defense.',
            'Cap Stonehearth GY, burn SH + Icewing, then DB bunkers.',
            '2-3 guard each tower. 4 towers down = Vanndar.',
          },
        },
      },
      { id = 'towers', label = 'Guard the towers',
        lines = { 'Stay on capped towers until they burn! Do not leave them alone.' },
      },
      { id = 'def', label = 'Back to defense',
        lines = { 'Defense needed! 10 go back and recap our towers and graveyards.' },
      },
      { id = 'boss', label = 'Kill the General',
        lines = { 'General time: everyone gather, wait for tanks, then pull together.' },
      },
    },
  },
}
