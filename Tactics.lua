local _, ns = ...

-- Anons metinleri. İstediğin gibi değiştir, sonra oyunda /reload yaz.
--
-- Her buton tek bir macro olarak gider ve oyun bunu 255 byte'ta keser:
-- satır başına 4 byte (/i + yeni satır) dahil. Türkçe harfler 2 byte'tır.
--
-- id 'open' olan buton maç başı planıdır. Bir satır listesi iki taraf için de
-- aynıdır; tarafa göre değişiyorsa { Alliance = {...}, Horde = {...} } yazılır.

ns.ORDER = { 'wsg', 'ab', 'dsi', 'av' }

ns.BGS = {
  ------------------------------------------------------------------
  wsg = {
    name = 'Warsong Gulch', short = 'WSG', ids = { 489, 2106 }, match = 'warsong',
    calls = {
      { id = 'open', label = { en = 'OPENING PLAN', tr = 'AÇILIŞ PLANI' },
        en = {
          'WSG: 1 flag carrier + 2 healers, 3 defend, rest escort and push.',
          'Do NOT fight mid. Grab the flag and run it home.',
          'Call the enemy carrier. Kill their FC = we cap.',
        },
        tr = {
          'WSG: 1 FC + 2 healer, 3 kişi defans, kalanlar FC ile saldırı.',
          'Mid\'de oyalanmayın. Bayrağı alıp eve koşun.',
          'Düşman FC yerini yazın. Onu kesersek cap bizim.',
        },
      },
      { id = 'efc', label = { en = 'Kill enemy FC', tr = 'Düşman FC\'yi kes' },
        en = { 'ALL on the enemy flag carrier! Get our flag back, slow and stun.' },
        tr = { 'HERKES düşman FC\'ye! Bayrağımızı alın, slow ve stun atın.' },
      },
      { id = 'fc', label = { en = 'Protect our FC', tr = 'FC\'mizi koru' },
        en = { 'Protect OUR flag carrier: heal, peel, stay with the FC.' },
        tr = { 'FC\'mizi koruyun: heal, peel, yanından ayrılmayın.' },
      },
      { id = 'def', label = { en = 'Defend flag room', tr = 'Bayrak odasını tut' },
        en = { 'Defense stay in our flag room. Slow and stun whoever grabs it.' },
        tr = { 'Defans bayrak odasında kalsın. Alan olursa slow ve stun.' },
      },
    },
  },
  ------------------------------------------------------------------
  ab = {
    name = 'Arathi Basin', short = 'AB', ids = { 529, 2107 }, match = 'arathi',
    calls = {
      { id = 'open', label = { en = 'OPENING PLAN', tr = 'AÇILIŞ PLANI' },
        en = {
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
        tr = {
          Alliance = {
            'AB: 2 Stables, 3 Lumber Mill, kalanlar Blacksmith.',
            '3 base tut = win. Her base\'de 2 kişi, flag\'den ayrılma.',
            'Yolda kavga yok. INC + sayı yazın.',
          },
          Horde = {
            'AB: 2 Farm, 3 Lumber Mill, kalanlar Blacksmith.',
            '3 base tut = win. Her base\'de 2 kişi, flag\'den ayrılma.',
            'Yolda kavga yok. INC + sayı yazın.',
          },
        },
      },
      { id = 'hold', label = { en = 'Hold 3 bases', tr = '3 base yeter' },
        en = { 'We have 3 bases. DEFEND them, do not push a 4th!' },
        tr = { '3 base bizde. SAVUNUN, 4. için dağılmayın!' },
      },
      { id = 'inc', label = { en = 'Watch and call', tr = 'Haber ver' },
        en = { 'Defenders: call INC early with number. Keep hitting the capper.' },
        tr = { 'Defans: INC\'i erken ve sayıyla yazın. Cap atanı kesin.' },
      },
      { id = 'switch', label = { en = 'Hit the weak base', tr = 'Boş base\'e geç' },
        en = { 'Do not zerg a defended base. Take the empty one.' },
        tr = { 'Kalabalık base\'e yüklenmeyin. Boş olanı alın.' },
      },
    },
  },
  ------------------------------------------------------------------
  dsi = {
    name = 'Darkspear Islands', short = 'DSI', ids = {}, match = 'darkspear',
    calls = {
      { id = 'open', label = { en = 'OPENING PLAN', tr = 'AÇILIŞ PLANI' },
        en = {
          'DSI: Group 1 + 2 go Ship, Group 3 go Tower.',
          'Hold bases, 2 guards on each. Bases > kills.',
          'Flag only to OUR base. Careful: water kills.',
        },
        tr = {
          'DSI: Grup 1 + 2 Ship\'e, Grup 3 Tower\'a.',
          'Base\'leri tutun, her birinde 2 kişi. Base > kill.',
          'Flag sadece BİZİM base\'e. Dikkat: su öldürür.',
        },
      },
      { id = 'flag', label = { en = 'Get the flag', tr = 'Flag\'e git' },
        en = { 'Flag is up: group mid, escort the carrier to our safest base.' },
        tr = { 'Flag çıktı: mid\'e toplanın, taşıyanı en güvenli base\'e götürün.' },
      },
      { id = 'stop', label = { en = 'Kill their carrier', tr = 'Taşıyanı kes' },
        en = { 'Kill the enemy flag carrier NOW! Knock them in the water.' },
        tr = { 'Düşman flag taşıyanı HEMEN kesin! Suya itin.' },
      },
      { id = 'hold', label = { en = 'Defend bases', tr = 'Base savun' },
        en = { 'Hold our bases! Rotate to the attacked one, do not chase kills.' },
        tr = { 'Base\'leri tutun! Saldırılana dönün, kill kovalamayın.' },
      },
    },
  },
  ------------------------------------------------------------------
  av = {
    name = 'Alterac Valley', short = 'AV', ids = { 30, 2197 }, match = 'alterac',
    calls = {
      { id = 'open', label = { en = 'OPENING PLAN', tr = 'AÇILIŞ PLANI' },
        en = {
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
        tr = {
          Alliance = {
            'AV: mid\'de savaşmadan güneye. ~8 kişi defans.',
            'Iceblood GY al, IB Tower + Tower Point, sonra FW kuleleri.',
            'Her kulede 2-3 kişi. 4 kule yanınca Drek.',
          },
          Horde = {
            'AV: mid\'de savaşmadan kuzeye. ~8 kişi defans.',
            'Stonehearth GY al, SH + Icewing, sonra DB bunkerları.',
            'Her kulede 2-3 kişi. 4 kule yanınca Vanndar.',
          },
        },
      },
      { id = 'towers', label = { en = 'Guard the towers', tr = 'Kuleleri koru' },
        en = { 'Stay on capped towers until they burn! Do not leave them alone.' },
        tr = { 'Kuleler yanana kadar başında kalın! Boş bırakmayın.' },
      },
      { id = 'def', label = { en = 'Back to defense', tr = 'Defansa dön' },
        en = { 'Defense needed! 10 go back and recap our towers and graveyards.' },
        tr = { 'Defans lazım! 10 kişi dönsün, kule ve GY geri alınsın.' },
      },
      { id = 'boss', label = { en = 'Kill the General', tr = 'General\'i kes' },
        en = { 'General time: everyone gather, wait for tanks, then pull together.' },
        tr = { 'General vakti: toplanın, tankı bekleyin, birlikte girin.' },
      },
    },
  },
}
