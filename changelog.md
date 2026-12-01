# Poulpix UI Immersive — What's new  (0.9.94)

Changes to the addon, day by day, newest first.

---

## December 1, 2026 (0.9.94)
**New**
- **Options easier to find**: the options are arranged by need. New pages: **HUD and alerts** (combat text, alerts, movement spells, crosshair, prompts and class reminders, taken from Combat tools and the minimap page), **Quests** (quest tracker, its order and filters, quest help, the reward that sells for most), **Automations** (vendors, junk, loot feed, fishing, group finder) and **Information** (gold counter, data bar, level up, interface), these two in place of the Tools page, and **Placement** (Positions and Layers on one page). The minimap page becomes "Minimap and menu"; the tooltip settings of the Tools page join the Tooltips section of Blizzard windows. Your settings are kept; the search finds every setting at its new place.
- **Reputation bar in your colour**: when the XP element shows a reputation, "Reputation colour" (Player page, Experience and reputation) lets you keep the colour of your standing with the faction or pick your own colour for the inside of the bar. The colour is also in Visibility and appearance, Player colours, "Reputation bar".
- **XP bar shapes like the other bars**: the XP and reputation bar now has the same shape choices as the health bars: gradient, flat, zigzag, bubbles, segments, every brush stroke and every orb, with the circle size for orbs. "Fills the class icon" and "Ring that fills" stay; your old Line and Orb choices become Gradient and Circle (orb). Player page, "XP bar shape".
- **Description in your language in the addon list**: the short description of the addon in the game's addon list now follows the language of your game client.
- **Music player**: a small arrow on the minimap (bottom left, movable with Unlock) opens a panel in the addon's look, unfolding in width then in height. Player tab: what is playing, with the name of the track, its group, a progress bar with the elapsed time and the length, its place in the playlist and the next track (the game gives no length: it is learned the first time a track is heard to the end, then kept); with the game's music, the zone and sub-zone; Previous, Pause / Play, Next, the music volume, and "Music by place": for the open world, cities and inns, dungeons, raids, battlegrounds and arenas, keep the game's music (the default) or play one of your playlists instead. Playlists tab: create, rename and delete playlists, shuffle on or off, play from any track, remove tracks. Library tab: the music of the game files, sorted in Forever (the new Forever zones and dungeons), Classic, Main themes, Outland and Northrend, with a search box; listen to any track, add it, or add a whole group in one click. Music that is not in your game files is greyed out and skipped; if a playlist has none left, the game's music plays and the player says so ("Retry" in the Library tries them again). The panel background has the same opacity as the minimap background. If the standalone Songweaver addon is enabled, this built-in player steps aside for it. Pause also silences the game's music. Playlists are shared by all your characters. Option on the Minimap page.
- **Quests accepted and turned in for you, from the start**: talking to a quest giver now accepts its quests and turns in the finished ones by itself, on every profile (it was off until now). Hold Shift while you talk to it to do it yourself. A quest with several rewards to choose from still waits for your choice. To turn it off: Quests page, "Accept quests" and "Turn in completed quests".
- **Bag sections in your order**: in the bag window (Categories display), drag the title of a section (Equipment, Consumables, Quest items, Empty slots, Keyring…) up, down or into another column to put it where you want; a line in your accent colour shows where it will go. A click still folds or unfolds it. The order is kept for the bags and the bank; Bags page, "Put the sections back in their first order" brings the first order back.
- **Crafter's Journal in the addon's look**: if the Crafter's Journal addon is installed, its windows take the addon's theme: the main window, its options, the panel next to the merchant (shopping list, items to sell, "Sell all"), the panels next to the professions window and the auction house, and its dialogs. They get the brush background of the windows (it can be chosen for it alone in the brush of each window), a dark neutral background in place of the brown one, your accent colour in place of its gold borders and highlights, the addon's title and text colours, and the addon's buttons, check boxes, input boxes and close buttons. Nothing in Crafter's Journal is changed; the option is on the Blizzard windows page, "Theme the Crafter's Journal addon".

**Fixed**
- **Class icon beside names**: a class icon kept appearing next to player names above their heads. The class icon of nameplates is removed, as well as its setting.
- **Scale of the raid frames**: the "Scale of the raid frames" slider changed nothing on the raid frames. The scale now applies as soon as you move the slider, and it is put back if the game resets it.
- **Raid group badge**: the badge could show the group of another raid member (Group 7 while you were in group 8). It now shows your own group, and it hides itself while it sits over the group or raid frames, which already show the groups (it stays visible when you Unlock, so you can move it).
- **Empty box at death**: after taking damage, the combat text element left an empty brush box above your character, which showed when you died and stayed after you came back to life. The combat text now has no background box: only the numbers float.
- **Cooldown layouts**: choosing a layout (Stacked above the health bar…) put every group back to "Icons (game grid)", which greyed out the shape, size and bar width settings. A layout now only moves the groups and keeps the presentation you chose.
- **Camera when you mount or dismount**: the shoulder offset changed a little before or after the mount appeared, so the character jumped to the centre for a few frames. It now changes at the very moment the mount appears or disappears.
- **Camera in a tight indoor place**: in a workshop or a house, where the camera cannot go back as far as asked, the shoulder offset kept growing as you zoomed out and the camera slid to the side. It no longer grows there: the camera moves back.
- **Background of the group tools panel**: the brushed edges of the panel background were cut off. The background now shows whole, like the other windows.
- **Questie icons under the nameplate background**: the bag or sword of Questie could go under the brush background of the nameplate and disappear. The icons now show above it.

## November 27, 2026 (0.9.93)
**New**
- **DungeonJournal in the addon's look**: if the DungeonJournal addon is installed, its windows take the addon's theme: the brush background of the windows (it can be chosen for it alone in the brush of each window), the dark neutral background, your accent colour in place of its gold lines and borders, the addon's text colour, and the addon's buttons, close button and scroll bars. Every dungeon shows the same colours (its own picture stays). Nothing in DungeonJournal is changed; the option is on the Blizzard windows page.
- **Quest items always sparkle**: the game's sparkle on quest items to loot (on the ground, on bodies) stays on. Graphics presets switch it off; the addon switches it back on at login and a second after any graphics change, after the fight if you are in combat. Your outline mode stays as you set it. On by default, under Quests, Quest help; switching it off takes effect after restarting the game. ForeverLootSparkles is no longer needed.
- **NPC titles on nameplates**: under the name of an NPC, its title as the game gives it (Artisan blacksmith, merchant, flight master…), smaller and in a soft colour. On by default; Nameplates page, Friendly NPCs, "Title under the name".
- **Target markers**: the marker set on a unit (skull, cross, square, moon…) now shows on its nameplate, above the name, on the target and focus frames, above the level and the name, and on the group and raid frames, in the top right corner (above the portrait on the classic party frames). It updates as soon as someone changes it.
- **Players' full name**: on Forever a character has a first name and a surname, and the game only shows the first name. The nameplates, the target, focus and target of target frames and the group frames now show both (Blue Gray). On by default; Nameplates page, Friendly players, "Players' surname after the first name".
- **Quests grouped by zone**: the quest tracker now shows the quests under the name of their zone, as in the quest log. Click a zone name to fold the whole zone (it then shows how many quests it holds), click again to unfold it; folded zones stay folded after a reload. Tracked recipes work the same way: they are grouped under the name of their profession (Blacksmithing, Cooking…), and clicking it folds or unfolds the reagents of all its recipes. On by default; page "Minimap, menu & quests", Quests and prompts, "Group the quests by zone (click a zone to fold it)". The tracker now shows 5 quests at most ("Quests shown at most" goes from 1 to 5), the others are counted in "+N more quests".
- **Social button hidden**: the social button (friends online count) that sat apart from the chat is now hidden. On by default; Chat page, "Hide the social button next to the chat" brings it back when unticked.
- **Group tools panel**: the game's raid manager (the strip on the left of the screen in a group or raid) is replaced by a panel in the addon's style. A small arrow tab sits on the left edge; click it and the panel opens in width then in height, with the same hatched background as the other windows. Inside: group or raid and members online, raid frames on or off, ready check, role poll, countdown when the game has it, the target markers (Unit tab) and the ground markers (Ground tab, cleared all at once with the last button), who may ping when the game has it, leave the group and leave the instance group. It fades with the group frames. The game's manager stays active behind it, only hidden. On by default; page "Group and raid", "Group tools panel in the addon's style". It does not open or close during a fight.
- **No more "You have unspent talent points" reminder**: the game's yellow bubble that pops up at each new level is hidden. On by default; Tools page, Level up, "Hide the "unspent talent points" reminder".

**Fixed**
- **Merchant window too large**: a merchant with many items made the window huge on a wide screen, and it could go past the edges of a smaller one. It now keeps a reasonable size on any screen (at most 5 columns, as many rows as fit in 80 % of the screen's height), the rest is reached with the mouse wheel or a scroll bar, and the list starts at the top each time you open it.
- **Questie icons in the middle of the screen**: Questie sometimes shows one of its map icons, already taken off the map, in the middle of the screen. The addon hides it as soon as it appears; Questie's icons on the map and the minimap are not touched.
- **Auctionator, Selling tab**: the gold, silver and copper boxes are as tall as the other boxes instead of much taller, and a long price label ("Prix d'achat immédiat" in French) goes on two lines instead of running over the item slot. Auctionator's confirmation windows (for example "you would get more gold selling it to a merchant") now look like the game's other popups in the addon's style: brush background, the addon's buttons. The same height fix applies to every input box drawn smaller than its frame.
- **Writing areas (guild information, message of the day…)**: the small darker box that showed only one line inside the writing area is gone, and a click anywhere in the area now puts you in it to write.
- **Game's level up message**: the game's "You've reached level N" no longer shows on top of the addon's level up window.
- **Data bar, Professions removed**: the Professions part never showed anything on this client, so it and its setting are gone.
- **Profession tabs in combat**: when the professions window was opened during a fight, its tab icons showed huge and out of the addon's style. They now keep their look in combat and go back into place as soon as the fight ends.
- **Questie icons on nameplates**: the bag or sword Questie puts on the monsters of your quests now sits right next to the health bar (or the name), instead of floating off to the side.
- **Shoulder camera (ActionCam)**: the camera offset to the side sometimes did not come back, often after a loading screen, because the game put back one of its hidden camera settings. The addon now puts its camera settings back as soon as the game changes them.
- **Shoulder offset too subtle**: with the camera far away, the character looked centred because the side offset stayed the same at every distance. It now grows with the zoom, so the character keeps the same place on screen near or far. The offset is now the same in every situation (world, mounted, combat, dialogue…), except on a flight path and while away, where the camera stays centred, and clearly marked by default; one slider sets it in Camera, "Shoulder offset", next to the shoulder side. On a mount the game shrinks the offset a lot, so it is multiplied there (x7 by default, so the character sits at the same place on foot and mounted; "Shoulder offset on a mount (correction)" to adjust it).
- **Bags suddenly very wide**: when the bag window did not fit below its top edge (for example with a "New items" section), its last sections went into a second column and the window doubled in width. It now uses the whole screen height and moves up if needed; a second column only appears when the content is taller than the screen.
- **Group and raid windows**: the role poll ("Choose your role") and the group finder role check now use the addon's theme, in group and in raid. Starting a ready check yourself no longer shows an empty black window: only the members who must answer get the themed ready check window.
- **Phase icon of party members**: the small icon shown when a group member is in another phase ("You cannot see this player, they are in a different phase") now fades with the group frames instead of staying on screen.

## November 19, 2026 (0.9.92)
**New**
- **Level up window** in the addon's style, in place of the game's: "Level N!", what the level gave you (health, mana, strength, agility, stamina, intellect, spirit, talent points; only what grew, so it follows your class) and the spells of the new level, new ones and new ranks, with their tooltip under the mouse. The list comes from the game's data, for every class and level without visiting the class trainer: by your race (mage teleports for instance), without the higher ranks of talents you did not take; names, icons and ranks in your game's language. Under them, the **dungeons and raids unlocked** at that level (from the game's data, those of your faction only). Shown 10 seconds (setting), a click closes it. /ih level N shows the window of any level to try it (Tools page: on or off, time, test button).
- **Addon icon**: Poulpix UI Immersive now has its own icon (a golden octopus on a brush ink disc), shown in the game's addon list, in the game's addon compartment of the minimap, at the top of the options window and of the setup wizard, and on the AFK screen.
- **Button on the minimap**, gathered in the addon bag with the buttons of your other addons: click opens or closes the options, right click unlocks the elements to move them (or locks them). It can be turned off on the Minimap page.
- **Merchants on one page**: every item of a merchant on a single page, the window grows in width (the game's 5 rows, more columns), and in height only when it would be wider than the screen. **Quantity window** of the addon's own on Shift + click on an item: type the amount or use -, + (Shift: ten at a time) and Max (what your money, the stock and your bag room allow), the total price shows as you type, Enter buys. No more limit of one stack per purchase: a large amount is bought in several steps. Both can be turned off on the Tools page.
- **Death window you can move**: drag the "Release spirit" window (and the resurrection ones) anywhere, it comes back at that place every time. Shift + right click on it puts it back where the game shows it.
- **Gold counter** in the tooltip of your gold (bag window and data bar), under the gold of your characters: what this character earns while you play, in total and per second, minute, hour and day. Money picked up (loot, quests) on one row, the looted items apart, valued at the vendor and at the auction house through Auctionator (its last scan; the vendor price when it has none), then the totals; below, the looted items, the most valuable first, with their vendor and auction house values. Money from vendors, trade, mail and the auction house and crafted items are not counted. Kept per character after /reload and logout until you reset it: Shift + right click on the gold, or the button on the Tools page.
- **Enemy nameplates in threat colours**: blue while the creature is on you, orange while you are losing it, red when it is not on you; normal colours out of a fight with you. On by default, the three colours can be changed (Nameplates page).
- **Keyring in the bags**: the keys and other important items of the key ring now have their own section in the addon's bags, at the very bottom, with its free slots to drop a key on (in the plain grid view, at the end of the bags).
- **Group finder eye you can move**: in unlock mode, drag the eye of the dungeon and battleground queue anywhere, on or off the minimap; a button on the Minimap page puts it back.
- **Faction emblem on enemy players**: a big Horde or Alliance emblem (the game's own) above the nameplate of the players of the other faction. Size, height and opacity on the Nameplates page; the Simulation mode shows it on its enemy player.

**Changed**
- **Flight timer** redrawn as a route at the bottom of the screen, over the black band of the flight camera: start and end with their zone, every stop on the way placed along the line, the time each one is reached, and a diamond that moves with you showing the time already flown. Click the next stop to land there instead of going to the end (the game only allows the next stop). Its width goes up to 1600.
- **Flight times known from the first flight**: a route never flown is now estimated from the real length of the path the taxi flies (taken from the game's own data), no longer from a straight line, and the stops sit at their true place along the route.
- **Distance to the target and focus** in the unit chosen on the Waypoints page (metres by default): the game's yards were shown with an "m". The game gives no addon the exact distance of an enemy, so it stays a range (exact for your group members outside instances).
- **Gear judge stat weights** show their unit: per 1 % for the chances (hit, crit, dodge, parry, block, as classic items give them), per 1 DPS for the weapon, per point for the other stats.
- **Gear judge profiles renamed** in one clear way: "<spec> - Solo / Group / Raid / AoE farming / PvP", with what sets it apart in brackets (two-hander, dual wield, old...), sorted by spec then situation. The spec names come from the game, in its language. "Leveling in dungeons" is now "Group".
- **Your own gear judge profiles**: "New profile from the one in use" copies the weights of your profile (at your level) into a profile of yours, then you type each stat weight as you like and name it. Each class has its own; they show at the top of the Profile list. Page Gear judge.
- **Camera max distance of your choice**: a slider on the Camera page sets how far the camera can zoom out, up to the limit the game allows (2.6 by default, about twice the game's normal distance, as with `/console cameraDistanceMaxZoomFactor`), set again at every login and /reload. It can be turned off (the game's own distance comes back). It replaces the situation camera's "Max camera distance" setting, whose value is kept.
- **Bag sections fold up**: a click on a section title (Equipment, Consumables, Quest items, Empty slots, Keyring...) hides its items, another click shows them again; an arrow on the left shows whether it is open. Remembered for the bags and for the bank, after /reload. The top of the bag and bank windows now stays in place when their height changes (a section folded, items added): they grow and shrink downward.
- **Quest items no longer needed**, on by default: the bags gather in their own section, at the bottom, the quest items that no longer serve: an item that starts a quest you have done, an item a quest gave you once that quest is done or abandoned, a quest item no quest of your log asks for. Its tooltip says why. An item no quest names but that a delivery quest of your log might need stays with the quest items, marked "maybe no longer needed". Nothing is destroyed for you. Bags page.
- **Minimap zoom**: the minimap starts fully zoomed out at every login and /reload (can be turned off, Minimap page), and the mouse wheel zooms it in and out (its zoom buttons are hidden).
- **Chat history and chat tabs on by default**: the chat comes back after a /reload or a login, and its tabs take the addon's look, without ticking anything (Chat page). Turned on once for every profile.
- **World map**: the zone levels on the continent maps, the flight masters on the map, the map fading while you move and the game behind the full screen map are on by default (turned on once for every profile). The dungeon entrances on the map are removed.
- **Group finder of the addon's own**, in its style: the groups and players listed in the game's group finder, searched by category and activity with the game's own search, in the languages you tick (yours is always included), then filtered by missing role (tank, healer, damage), by class present, by level, groups and players alone. The groups being formed and the players looking for a group are listed apart, each under its title, with a scroll bar. Column titles (group leader, dungeon or activity, roles, listed since) sort each part with a click, the other way with a second one. Each row shows the leader, the activity, the roles already there with the game's role icons (and the group's size, 4/5), the comment and the time listed, with Whisper and Ask to join (Invite for a player alone); the tooltip lists the members. Your Group Finder key opens it in place of the game's window (can be turned off), the side tabs open the game's own tabs (create a listing, browse, who list), and the game's window has the addon's tab too, to come back. Tools page, or /ih lfg.

**Fixed**
- **Guild control window**: the page list (Guild ranks, Permissions...) hung half outside the window over the close cross; it now sits on the left, right above the page's content. The cross is in the title bar, and the list of officer rights no longer runs over the Promote, Demote... boxes.
- **Flight timer** gone after a /reload during a flight: the flight in progress is kept and comes back with its route, stops and time.
- **Money fields** (black market auction house bid, mail, trade...): the game's border no longer shows inside the addon's box.
- **Cancelling a buff** with a right click on it did nothing: it works again, for every buff (cast by others, food, scrolls too).
- **Gear judge window** hard to read: the descriptions of the stat weights, long stat names (Melee weapon DPS) and some key numbers (Avoidance and block) were cut with "..." or ran over their value. They now go on a second line when needed, the value keeps its own room on the right, and the descriptions are a little bigger.
- **Bag search bar** a little shorter than the icon buttons on its right: it now has exactly their height.
- **Loot feed**: the looted items, reputation gains and skill ups never showed up (the game's lines were never recognized); they show again, and the gold counter's looted items fill up.
- **Bags list view removed**: it made the window far taller than the screen with full bags. Bags set to it now show the categories. In the category view, the sections now go on in a second column (and more) rather than leaving the bottom of the screen.
- **NPC dialogue camera**: the close-up when you talk to an NPC went into your character (4 yards, 1 yard aside). It now comes to 7 yards and 0.6 aside; a setting you changed yourself is kept (Camera page, NPC dialogue).
- **Layer change notice** ("The world around you will be refreshed in 3 minutes..."): it now has the addon's look, like the tooltips.
- **Warning popups** (destroy an item...): the warning icon sat at the bottom left of the window, under the buttons; it is now on the left, centred on the message and its buttons.
- **Item card opened from a link**: its close button still had the game's cross, it now has the addon's.
- **Dressing room**: the bottom buttons were below the window's background, and the side list of the set's items had no background (the game's ornate frame over the world); both now sit on the addon's plate.
- **Chat shown by the mouse in flight**: with the cinematic camera of flights (black bars), the chat blinked on and off under the mouse; it now stays while the mouse is on it, then fades out.
- **Cast bars under the nameplates**, and the target and focus cast bars: they show enemy casts again when the game hides the cast times (often in combat); the game then times the bar itself.
- **Spells could not be dragged to the bars and items could not be moved or thrown away** while a container that does not open (locked box, level or key needed) was in the bags: automatic opening used it again every 0.6 s, which dropped whatever was on the cursor. It now waits while something is on the cursor and gives up on an item after two tries. Junk selling at vendors also waits while something is on the cursor.
- **Bubble of the group finder eye** (In the list, requests waiting...): it now has the addon's tooltip look.

## November 12, 2026 (0.9.91)
**New**
- **Red error messages hidden** (on by default, Tools page, "Interface"): "Not ready yet", "Out of range" and the like no longer pile up at the top of the screen; the useful ones stay (bags full, not enough money, quest log full...).
- **Tab and button icons**: new choice on the Windows page, white (the accent on the selected one) or the class colour, for the tabs of the windows, the character sheet buttons and the menu dock.
- **Gear judge** (to do without Sharpie's Gear Judge, page "Gear judge" of the options): every item gets a score for your class, spec and level, compared with what you wear.
  - **Item tooltips**: the score, the profile used, the verdict ("Upgrade +X / +Y %", "Downgrade", "Worn") and the stats gained and lost, health from Stamina and mana from Intellect included. Two rings or trinkets: against the weaker one; a two-hander: against main hand and off hand together; items your class cannot use say so.
  - **Green arrow** on the upgrades in your bags, and a message when you loot one.
  - **Character sheet**: the new scales button next to the sheet's tabs swaps the stats for the judge: score profile, total score, key numbers of your role (defense, dodge, parry, block, hit, crit, spell power...), missing enchants, and every stat weight with what the stat does.
  - **Profile**: picked from your talents and level (leveling solo or in dungeons, then the level-60 profiles), or chosen in the options. `/ih gear` shows what the judge reads.
  - Stat weights and leveling curves: Sharpie's Gear Judge by Supersharpie (sharpiesgearjudge.web.app), CC BY 4.0, converted for Poulpix.
- **Junk lists and rules** (to do without Dejunk): the addon now decides what is junk with lists and rules, and sells it at vendors one item at a time.
  - **Four lists**: to sell and to keep, for all your characters or for this profile. Open them with the list button at the top of the bag window, Shift + click on the "Junk items" element, or the button on the Tools page. Drop an item from your bags on a list to add it, right click a line to remove it, paste item numbers or links to add many at once, Export to copy a list.
  - **Rules** (Tools page): grey items (on), white weapons and armour, green and blue weapons and armour under an item level, soulbound gear only (on).
  - **Never sold**: the "to keep" lists, quest items, items of an equipment set, epic items (unless listed) and items without a sell price.
  - **Safe selling** (on): 12 items at most per visit, so the vendor can buy them back; a chat line says how many were sold and for how much.
  - **Item tooltips** in your bags say whether the item is junk and why, or which list keeps it. The bag coin, the junk group of the bags and the "Junk items" element follow the same rules; middle click in that element now puts the item on the "to keep" list (the items hidden before are kept items now).
- **Addon buttons bag on the minimap** (on by default): the buttons of your other addons no longer pile up around the minimap. They go into one bag, opened and closed by a small button in the minimap's top left corner; it closes by itself once you click one of the buttons or anywhere else on the screen (or Escape); unlock the HUD to move that button anywhere on the screen, like any other element. The mail icon now sits in the minimap's bottom right corner and can be moved the same way, in the addon's window style. Their own pins on the map (Questie, GatherMate...) stay on the map, always visible. Turn it off on the "Minimap" page. Their tooltips wear the addon's theme.
- **Stat tooltips on the character sheet**: hovering a stat of the sheet shows the game's own detailed tooltip, as with the game's sheet (movement speed: run and swim speed, base speeds). New "General" group at the top: health, rage / mana / energy, movement speed. `/ih stats` tells where each line takes its tooltip from.
**Changed**
- **New defaults**: a fresh install (or a new profile made from the defaults) starts with the HUD always visible, a dragon on the target frame and the nameplates, no nameplate border, no NPC auras on plates, action bar 3 shown, the data bar, threat in the combat text, target of target, the distance to your target, quest levels and the current zone only in the tracker, the auto features (repair, quick loot, open containers, skip movies, summon pet, delete confirmation filled in, loot feed), gathering skill and quest values in tooltips, the flight timer, a lighter vignette, no clock, no waypoint arrow and no stance reminder, and the elements in new places. Your own settings do not change.
- **The addon's bags and bank always on**: one window for every bag and the bank in the same style, without an option to turn on (the two boxes of the Bags page are gone). If another bag addon is loaded (Bagnon, AdiBags, ArkInventory, Baganator, BetterBags...), the addon leaves the bags to it.
- **Junk sold at vendors by default**: the option is on for new profiles and was turned on once for the existing ones (turn it off on the Tools page).
- **Lighter on your computer**: the addon does much less work every frame. The bars no longer run a timer when nothing moves, and fifteen of the addon's background checks now share one quiet timer instead of each running every frame. Nothing changes on screen. Switching tabs on the character sheet no longer restyles the sheet six times in a row. Your weapon enchants and the quest list of the map are also read with less work.
- **Smaller saved file**: the window snapshots taken with `/ih mouse` filled almost all of the addon's saved file (3.6 MB out of 3.7 MB), read at every login and written at every logout. Only the 6 latest are kept now, for 3 days, and each one is shorter, so logins and reloads are quicker.
- **Options window**: a small round bullet before each category name, gold on the open page.

## November 6, 2026 (0.9.90)
**New**
- **Queue icon** (dungeon finder, battlegrounds): its size, its corner on the minimap and its offsets can be set on the "Minimap" page. It is smaller by default and sits in the minimap's corner instead of floating over the map.
- **Collections icon in the menu dock**: a new icon opens the Collections window (mounts, pets, toys and the Appearances tab for transmog), so it no longer takes the game's menu to reach it.
- **Zones on the flight map**: the flight master map now shows the world map of the continent, with its zone borders, under the flight points. Hovering a zone lights it up and shows its name and level range.
- **Distance to your target and focus**: finer steps (the game's ranges of many items are now used on top of your spells), and the exact distance for your group members outside instances. The game does not give the exact distance of other units to addons.
- **Friendly nameplates in dungeons, raids and battlegrounds**: the game locks them for every addon, so instead of the game's grey bars your allies now show their name only, in the addon's font and class colours (friendly NPC plates off there), like EllesmereUI does. Choose "names only", "hidden" or "the game's plates" in Nameplates > Friendly players. Back to normal outside.
- **Breath bar**: breath under water, fatigue in deep water and feign death now use a bar in the addon's style: a brush bar on its brush background by default, a colour per timer, name and time left, movable like the other elements. The game's own grey bar is hidden while it is on. Options in "Waypoints & world" > Breath bar: on, width, bar height, bar shape (same choices as the health bar), the three colours, move; its background is chosen with the other elements in "Visibility and appearance".
- **Group and raid frames fade with the HUD**: when the HUD hides (in flight, while moving, in towns), the group and raid frames now go with it instead of staying on screen. They come back with the HUD and stay on screen in combat. Option on the "Group and raid" page.
- **Hidden elements come back under the mouse**: move the mouse onto a hidden element (the HUD, the chat, the group and raid frames, the damage meter) and it shows again while the mouse is on it, then fades a moment after the mouse leaves. A cursor left resting where an element sits does not keep it on screen, and turning the camera with the mouse does nothing. Option in "Visibility and appearance" > Visibility rules.

**Fixed**
- **Nameplates**: a plate no longer shows up huge across the screen now and then. While the game is still placing or resizing a plate, ours stays hidden instead of being drawn at a wrong size, and its size is checked every frame.
- **Quest titles in NPC dialogues** (gossip and quest greeting): readable in the addon's text colour instead of black on the dark background. Close and open the dialogue again if one is already open.
- **Menu dock**: the "Game menu" gear opens the game menu again (it did nothing when clicked). Clicking it again closes the menu.
- **Coins in windows** (vendor prices, your gold at the bottom of the vendor window, and other money amounts): gold, silver and copper coins keep their colours again instead of all showing grey, so they can be told apart.
- **Guild member panel** (click a member in the guild roster): the panel that shows the member's details has its brush background again, like the other windows, instead of being see-through over the game world.
- **Quest rewards**: the reward you pick when turning in a quest now gets a golden glow around its frame, so you can see which one is selected before you click Complete Quest.
- **Collections window**: its tabs (mounts, pets, toys, appearances) now sit in a row above the window, like the tabs of the character sheet and the social window, instead of a column on the right side.
- **Flight map**: the map of the flight paths window is visible again instead of a flat grey panel with only the flight points on it.
- **Lua errors in instances**: hovering units, objects or action buttons in a dungeon no longer floods the error window about "secret" values. The tooltip and window theme no longer compare text colours that the game hides from addons there.
- **Bank**: the addon's bank window shows the button to buy the next bag slot (bank tab) again, with its price, and the locked slots show their padlock. The bag slots row no longer starts with the bank itself and places or takes bags in the right slots.
- **Buying a bank bag slot**: the addon is no longer blocked ("blocked because of an action only the Blizzard UI can use") when you confirm the purchase; the addon's buy button now presses the game's own buy button.
- **Free slots in the bank**: the count of empty slots (and the "Free slots" total) matches the game's bank again; it also counted old bank containers that do not exist on this client.
- **Your buffs out of combat**: hovering a buff shows its tooltip again (over the whole line in "Bars" style: icon, name and bar), like your debuffs. Right click still removes the buff.
- **Buff tooltips during a fight**: they now take the addon's tooltip theme instead of the game's gold frame.
- **Quest and item links in the chat**: clicking a link no longer shows the error "dress ItemRefTooltip failed"; the link's tooltip keeps the addon's tooltip theme.
- **Check boxes in the group finder** (list of zones and dungeons): ticking a box fills it again, so you can see what is selected.
- **Loot rolls**: the roll window (need / greed) no longer jumps away for a moment during a fight; it stays where you placed it.
- **Friendly nameplates after a dungeon**: leaving a dungeon, raid or battleground, your allies' plates sometimes stayed in the game's own look (grey bars with the level). The addon now notices those plates and has the game make them again, so they come back in the addon's style a moment after the loading screen.
- **Auction house purchase window**: when the price is updated before you buy, the notice no longer sits on the Buy now and Cancel buttons; it is shown above them. The window also lost an empty title strip at its top.
- **Text fields in confirmation windows**: the field where you type (adding a guild member, naming something…) no longer shows the game's dark box inside the addon's box.
- **Buffs of a group member**: the small window showing a group member's (or pet's) buffs and debuffs when the mouse is on the game's party frames now takes the addon's colours (dark background, border in your accent colour).
- **World map with OpenMap**: the map can be dragged by its title bar every time again. OpenMap moves the map itself and puts back its own saved place, so each step of the addon's drag was undone and the map only moved when the grab landed on OpenMap's part of the title bar. With OpenMap on, the addon now leaves moving the map to it.

## October 23, 2026 (0.9.89)
**New**
- **Setup wizard**: the first time you play a character with the addon, a short tour in your game's language shows the main features page by page (profile, HUD, player and target, action bars, nameplates, group, combat tools, bags, windows and chat, minimap and quests, camera and world, tools). Each option is explained in a line and shows on screen as soon as you tick it, with sample data on every element; keep the page, undo it and move on, or skip the whole tour. It comes back where you left it after a /reload, waits for the end of combat, and never shows again on that character once done or skipped. Characters that already used the addon are not asked. Run it again with /ui setup (or /ui tutorial).
- **/ui**: the addon's commands also answer to /ui.

**Changed**
- **Your buffs and debuffs** are sorted by time left, in the same order in and out of combat: weapon enchants first, then the auras by time left, auras without a timer at the far end.
- **/ih report**: a "Combat auras" part tells how your buffs and debuffs are drawn during a fight (take the report in combat).

**Fixed**
- **Your buffs and debuffs** in the "Bars" style keep their look in combat: icon, name, bar and time left, in one column after your weapon enchants (they turned into bare icons with a timer).
- **Aura backgrounds during a fight** (your buffs and debuffs, target and focus auras): each aura gets its own background, which comes and goes with it, instead of one background stuck at its largest size.
- **Blizzard windows** opened during a fight (game menu, settings, pop-ups...) take the addon's theme straight away.
- **Distance to your target and focus**: no more blocked actions in combat when your target is friendly.
- **Chat and damage meter**: after a /reload or a login they show up at their place straight away (they waited a few seconds at the game's own place before moving).
- **Unlock and move**: while the game counts you in combat, one message every few seconds instead of one per click.
- **Lock button** (Unlock and move): in the addon's look instead of the game's red button.
- **Loot feed and junk items**: their sample lines go away when you lock the elements again (they stayed on screen until the next loot).
- **Worn-out gear**: the game's armour figure showing your broken pieces is hidden with the other replaced Blizzard frames (the data bar and the repair prompt already tell it).

**Removed**
- The **Totems** element and its options (your totems, timer, empty slots, icon size and spacing, hiding the game's totem buttons). The game's own totem buttons show again. The Shaman call totem bar stays.

## October 19, 2026 (0.9.88)
**Fixed**
- **Damage meter**: the settings gear lines up with the buttons beside it (it sat a little lower).
- **Data bar**: its background follows the general background opacity like the other elements (it was darker).

## October 19, 2026 (0.9.87)
**Fixed**
- **Group finder**: one painted background over the whole window, the Back and Sign up buttons included (a smaller one stopped above them); the "Who" search button in the addon's look with a small magnifier in your class colour; "Filter" written on the left like the other drop-downs; the refresh button of "Browse groups" as high as the drop-downs beside it.

## October 19, 2026 (0.9.86)
**Changed**
- **Group finder**: its three tabs sit in a row above the window, like the character sheet; one painted background only; on the "Who" tab the search box, the search button and "Filter" line up at the same height, with a small magnifier in your class colour.
- **Damage meter**: the settings gear has a single outline.

**Removed**
- The "More on the nameplates" options: faction badge, fainter plates out of reach, bar colour with your debuff, combo points under your target's plate.

## October 18, 2026 (0.9.85)
**New**
- **Loot feed**: what you loot, earn, reputation and skill ups, with an optional gold per hour line.
- **Junk items** window: the cheapest junk in your bags, delete with Ctrl + click; it can show only when your bags are nearly full (the free slots show in its title).
- **Automations**: repair and sell junk at vendors, fast looting, the only dialogue choice picked for you, DELETE typed for you, cinematics skipped, a "Train all" button, clams and boxes opened, your companion pet summoned again.
- **Frame rate** display and **coordinates** under the world map.
- **Bags**: a list view (name, count, price) and quick actions to disenchant or pick a lock in one click.
- **Click casting** on the group and raid frames: a spell (or target, or the member menu) on each mouse button with Shift, Ctrl or Alt, and keys that cast on the member under the mouse.
- **Missing buffs** on the group frames: an icon on each member who lacks a buff you can cast (Fortitude, Arcane Intellect, Mark of the Wild, your blessing...).
- **Distance** to your target and your focus beside their frames, with its own settings: position (left, right, above, below, on the frame), offsets and text size.
- **Nameplates**: fainter plates out of reach of your spells, a bar colour while your debuff is on the unit, a faction badge on player plates, your combo points under your target's plate.
- **Interrupt**: cast bars of the target, focus and nameplates coloured by whether your interrupt is ready, and an **interrupt bar** for your focus (or target) with your interrupt's cooldown, a bar shape like the other cast bars, and its icon, spell name and times as you like.
- **Quest tracker**: order by level, zone, progress or name, only the quests of your zone, completed quests hidden, level before the title, objectives coloured by progress, the quests of your zone watched for you.
- **Quest help**: sounds when an objective is done and a quest is complete, progress told to your group, quests accepted and turned in for you (Shift held: no).
- **World map**: dungeon and raid entrances on the continent maps and the map of Azeroth too.
- **Data bar**: gold, durability, frame rate, latency, zone (with coordinates), reputation, professions, free bag slots, experience and time in one line; click a part to open the matching window.
- **Combat text** above your character: damage and heals you take, dodges and misses.
- **Alerts** in the middle of the screen: low health, low mana, aggro in a group, a movement spell ready again.
- **Movement spells** (Sprint, Blink, Charge, Dash...) with their cooldown.
- **Crosshair** on your character.
- **Chat**: the chat comes back after a /reload or your next login, and tabs in the addon's look.
- **Key binding mode** for the action bars: hover a button, press a key (/ih kb).
- **Spellbook** in the old layout: two columns of spells a page, the spell lines on the side, your pet's spells, every rank if you want. Click to cast, drag to a bar; it opens in combat too.
- **Macro editor**: your general and character macros, name, icon picker, text with its letter count, new / save / delete, drag to a bar.
- The spellbook and the macro editor can replace the game's ones (page "Blizzard windows"; the talents stay in the game's window); also /ih spells and /ih macros.

## October 17, 2026 (0.9.84)
**New**
- **Flight timer**: route, bar and time left while you fly. It learns how long each flight lasts.
- **World map**: level range of the zones on the continent maps, places explored by your other characters, flight masters and dungeon entrances, map fading while you move, the game visible behind the full screen map.
- **Fishing**: one key equips your pole, puts on a lure, casts and reels in; double right click to cast; louder fishing sounds.
- **Tooltips**: the skill needed by herbs and ore veins, shorter stat lines on items.
- **Quests**: the reward that sells for most is marked with a coin.

## October 17, 2026 (0.9.83)
**New: Combat tools page**
- **Threat**: a list of everyone's threat on your target, with the line not to cross and a warning sound; your threat % beside the target and focus; a coloured edge round your health bar when you get aggro.
- **Swing timer** for main hand, off hand and ranged weapon.
- **Mana**: five second rule and mana ticks on the mana bar, mana of the spell being cast, and the druid's mana under the resource bar in cat or bear form.
- **Icon of your stance, form, aspect or aura.**
- **Hunter pet mood** beside the pet health bar.
- **New spell ranks** replace the old ones on your action bars.
- **Shaman imbues** (Rockbiter, Flametongue, Windfury...) show with your buffs.

**Fixes**
- The shaman call totem bar is back, and can be moved.

## October 17, 2026 (0.9.82)
**Behind the scenes**
- Maintenance of the tools that build the addon's textures. Nothing changes in game.

## October 17, 2026 (0.9.81)
**Installation**
- The addon's folders were renamed. When you update, delete the old `Poulpix_UI_Immersive` folder from `Interface\AddOns` first, then copy the new one.

## October 16, 2026 (0.9.80)
**Improvements**
- **Combo points and cast bars** take every health bar shape (gradient, brush strokes, orbs...). Each shape list now says which bar it is for.

**Fixes**
- Combo points show again.

## October 16, 2026 (0.9.79)
**New**
- **Cooldowns**: each group (essential cooldowns, utility cooldowns, tracked buffs) can be switched off.

**Improvements**
- **Cooldowns settings**: a general section, then one section per group.

## October 16, 2026 (0.9.78)
**New**
- **Combo points as their own element**: choose "Free element" and move them anywhere with "Unlock and move", with their own scale.
- **Action bars 6, 7 and 8** of the game can be shown, with the same settings as the other bars.

**Improvements**
- **Nameplate settings** are sorted into clear sections: health bar, name and level, health text, resource bar, elite decoration, cast bar, then each kind of unit.
- **Class colours on nameplates** (players in their class colour: blue shaman, purple warlock...) are now in the "Health bar" section, and they work in more cases.

## October 16, 2026 (0.9.77)
**New**
- **Combo points**: choose their shape (square, circle, hexagon…), width, height, spacing and place (below or above the resource bar), without touching the resource bar.
- **Elite decoration**: the game's dragon (elite, rare elite) or skull (boss) next to the target, focus and nameplate bars. Left, right or both sides, adjustable size.
- **Nameplates like the target frame**: adjustable width and height, level before the name.
- **Display conditions for every kind of unit**: health bar and buffs / debuffs of enemy players, monsters and friendly NPCs can be set to Never, In a group / dungeon / raid, In a dungeon or raid, or Always. Monsters and NPCs now have separate settings.
- **Loot rolls (dice) can be moved** with "Unlock and move", with their own scale.

**Fixes**
- Health and power numbers on nameplates are now drawn above the bar, not behind it.

## October 15, 2026 (0.9.76)
**Fixes**
- **Right-click on a buff in battlegrounds and dungeons**: it cancels the buff again.
- **Target, focus and nameplate auras in battlegrounds and dungeons**: they show again, drawn by the game the same way.
- **"Bars" look in those places**: the game gives neither the spell name nor anything to fill a bar with. The icon shows with the remaining time where the bar would be.

## October 15, 2026 (0.9.75)
**Fixes**
- **Cooldowns in battlegrounds and dungeons**: the action bars show the recharge swipe again, and the icon turns grey while the spell recharges. The global cooldown alone does not grey the buttons.
- **Your buffs in battlegrounds and dungeons**: when the game hides your auras from add-ons, the game itself draws them in the "Your buffs" row (spells, totems, with their duration), after your weapon enchant. Elsewhere nothing changes.
- **Buff reminders**: no more false "Missing" in dungeons either.
- **Target bar in the middle of the screen**: when your target is behind the camera, no bar shows in the middle of the screen any more. The big red band (the game's own health bar left visible) is gone too.

## October 14, 2026
**New**
- **Bank in the addon's style**: at the banker, a "Bank" window matching your bags opens, with your bags beside it. Categories, search, sorting, free slots. Right-click moves an item from your bags to the bank and back.
- **Bag slots**: a button shows your equipped bags (drag and drop to swap them) and, at the bank, your bank bag slots with the price to buy the next one.

**Fixes**
- When the interface hides (camera mode, walking), the chat background and the social button now hide too.
- **Battlegrounds**: action bar cooldowns show again (they stayed frozen), and your buffs (spells, totems) are back in the "Your buffs" row.
- **Buff reminders**: no more false "Missing: Lightning Shield" while you have it. In battlegrounds these reminders stay quiet when the game hides your buffs.
- **Resurrection box**: the painted background now fits its content in width too.
- **Enemy target bars**: a bar that popped up in the middle of the screen is no longer drawn while the game's plate is not placed yet. New `/ih plates` command to send us the details if it happens again.

## October 13, 2026
**New**
- **The addon's own bags** (turn them on in the "Bags" tab): all your bags in one window in the addon's style.
  - Items sorted into categories: new items, equipment, consumables, quest items, trade goods, recipes, gems, containers, keys, other, junk. You can also choose a single grid.
  - Empty slots are gathered into one slot that shows how many are free.
  - Search, sorting, item level on equipment, slot border in the item's quality colour, a coin on grey items and a "Sell junk" button at vendors.
  - Slot size, slots per row and spacing can be changed. The window can be moved.
- **Your characters**: the addon remembers each character's bags, bank and gold.
  - A button shows another character's bags.
  - Hover your money to see the gold of all your characters.
  - Item tooltips show how many each character owns.
- **Starting settings**: a new player now starts with the author's full setup (brush-stroke bars, health orb, element positions…).

**Fixes**
- Message boxes ("Logout in 19 seconds"…) now always have a background of the right size.
- Windows and bags stay on screen when you change resolution or play in windowed mode.
- The backpack icon in the game's bags is the right size.

## October 12, 2026
**New**
- **The game's damage meter** takes the addon's style: painted background, brush-stroke bars, matching font and buttons.
- **The chat and the damage meter** move like the other elements, with "Unlock and move".
- **Settings easier to find**:
  - the chat and the damage meter each have their own tab;
  - "Visibility and appearance" is split by family (Player, Target, Focus, Group, Action bars…).
- **When the interface hides**, the chat, the damage meter and the minimap icons hide too.

**Improvements**
- **Contacts window**: tabs in a row at the top left, hover in your class colour.
- **Quest log**: rewards scroll with the text and no longer cover it. The Abandon / Share / Track buttons stay inside the panel.
- **Calendar**: weekday names in white, close button in the right place.
- **Game options**: menu arrows in your class colour.
- **Much lighter character sheet**: no more small stutters while it is open.

**Fixes**
- The damage meter no longer shows Lua errors and displays its lines correctly.
- The target (or focus) health bar now disappears when the target dies or is cleared during combat.
- The sample cooldowns now disappear when you leave "Unlock and move".
- The game's message boxes have their text in the right place and buttons in the addon's style.

## October 9, 2026
**New**
- **Party and raid frames** in the addon's style: brush-stroke bars, class colours, adjustable backgrounds and borders.
  - They have their own "Group and raid" tab and move with "Unlock and move".
  - Simulation mode shows a sample party and raid.
- **Cast bar shapes**: for your cast bar, the target's, the focus's and the nameplates'.
- **Tooltip health bar** as a brush stroke.
- **Loot rolls** in the addon's style, with a sample you can show (`/ih roll`).

**Improvements**
- New "brush square" icon shape.
- Tooltip text has more room around it.
- Cooldown groups stay in place and keep their size.

## October 8, 2026
**New**
- **The addon's own focus frame**, with every option of the target frame, in its own tab.
- **Quick focus**: Shift + left click on a bar sets it as your focus.
- **New folder**: the addon now installs in the `Poulpix_UI_Immersive` folder. Your settings are carried over automatically.
- **Support report** (`/ih report`) to copy when reporting a problem, and `/ih help` for the list of commands.
- **More game windows in the addon's style**:
  - guild and communities window;
  - Legacy window;
  - professions (tracked recipes appear in the quest tracker);
  - map;
  - NPC dialogs, vendors, mail and friends.

**Improvements**
- Windows open much more smoothly: fewer stutters and less memory used.
- Right-click menus are in the addon's style.

**Fixes**
- No more "action blocked" message with right-click menus and focus.

## October 7, 2026
**New**
- **Cast bars**:
  - a special colour for spells that can't be interrupted;
  - tick marks on channelled spells;
  - a latency zone;
  - "Interrupted" stays on screen for a moment.
- **Screen**: edges pulse red when your health is low, big cursor in combat, repair reminder.
- **Class reminders** when a buff, pet, poison, stance or aura is missing.
- **Profiles**: export and import in one line of text, automatic profile by situation (solo, party, dungeon, raid, mounted…).
- **Search in the settings** to find an option by keywords.
- **Absorb shields and incoming heals** shown on health bars.
- **New elements (off by default)**: totems, raid group badge, target of target, pet.
- **Character sheet**: item level and durability on each slot (option).
- **Orb shapes** (octagon, hexagon, diamond, pentagon, brush) and 8 **brush-stroke bars**.
- **10 new painted backgrounds**.

**Improvements**
- Right-click an element in "Unlock and move" to open its settings.
- Settings reorganised by topic.
- Effects are no longer cut off in a square.

## October 6, 2026
**New**
- **Brush-painted backgrounds** behind the elements, the windows and the camera mode bands, with several styles to choose from, per element and per window.
- **The game's cooldown manager** in the addon's style:
  - several presentations (icons, column, icons and bars) and layouts;
  - each group can be moved.
- **Icon shapes everywhere**: square, circle, rectangle, octagon, hexagon, pentagon.
- **Animated effects with conditions** (low health, proc, target casting…), on any element or anywhere on screen.
- **Temporary weapon enchants** (poisons, Rockbiter Weapon…) shown with your buffs.
- **Tooltips follow the cursor**.
- **Game options, character sheet, reputation and skills** in the addon's style.
- **Pets**: nameplates with their own settings.

**Improvements**
- Quest tracker: every tracked quest, new ones added at the bottom, quest item buttons.
- Lighter friendly player nameplates (name only, except in a party or a dungeon).

**Fixes**
- No more "action blocked" message at login.
- The flight path map displays correctly.

## October 5, 2026
**New**
- **Three-column character sheet**: equipment, model, and every stat at once.
- **Game windows in the addon's style**: bags, spellbook, quests, friends, guild, vendors, auction house, professions…
  - Every window can be moved and keeps its place.
- **Game tooltips** in the addon's style.
- **Your class colour** used as the accent colour everywhere.
- **Your buffs and debuffs** in movable elements.
- **Adjustable action bars**: button size, number of buttons, grids, direction.
- **Bar shapes**: gradient, flat, zigzag, bubbles, segments, orb.
- **Rarity borders** on the target and nameplates (rare, elite, boss).
- **Experience fills your class icon**.
- **Display layers** to choose which element sits in front.
- **Minimap** round, square or rectangular.
- **The addon's own game menu and bag icons**.
- **Addon logo** on the AFK screen.
- **New name**: Immersive HUD becomes Poulpix UI Immersive.

**Fixes**
- Several Lua errors and stutters when changing settings.

## October 4, 2026
**New**
- **New settings window**: categories, sections, drop-down lists, settings greyed out when they have no effect.
- **Situational camera**: combat, mounted, dungeon, NPC dialog, AFK…
- **Waypoints and ping** on screen, on the minimap and on the world map.
- **Zone name** shown elegantly each time you enter a new zone.
- **Animated effects**: over 1,000 of the game's spell effects to place on your elements.
- **Class and race emblems** drawn for the addon.
- **Simulation mode** (`/ih sim`) to see and place everything without fighting.
- **Profiles** per character.
- **Class colours** on the bars.
- **Smooth bars** with a trail on lost health.
- **Value texts** (current, max, percent…) of your choice.
- **Buffs and debuffs** on the target and nameplates.
- **The addon's own nameplates** for every unit.
- **Game menu and bags** as icons, other addons' buttons tucked around the minimap.
- **9 languages**: English, French, German, Spanish, Chinese, Korean, Russian, Japanese, Arabic.

## October 3, 2026
**First version**
- Health and resource bars, combo points, clock, minimap, quest tracker, vignette.
- The interface fades out of combat.
- The addon's own action bars.
- Element move mode.
- Restyled target frame, cast bar and chat.
