# VR Realms Creator Kit

**v0.6.12 (Alpha)** · Unreal Engine **5.8**

Build maps and avatars for [VR Realms](https://vr-realms.com) and publish them to the Steam Workshop.

No Visual Studio, no C++, no game source needed. Just Unreal Engine 5.8 and a Steam account that owns VR Realms.

> **New in 0.6.12:** **Import Unity world, closer to the original.** **Painted colors**: colors painted straight on a mesh come over now. Parts that arrived plain white or grey get their colors. **Glowing parts**: signs, screens, neon and other materials that need no light in Unity stay bright at night. **Compressed meshes** come over. Before, they were left out of the world. **Pictures**: the import no longer takes a picture of waves, noise or light for the color of a material. A world you imported before does not change by itself: import it again under a new name.
>
> **New in 0.6.1:** **Import Unity world, repaired.** **Pictures and materials** come over much more completely: materials kept inside a model, material variants and worlds with their own shaders. Imported surfaces no longer turn into a grey checker in the game after the lights are built. **Lights** keep the reach they had in Unity, and lights inside a model come too. Build the lights after the import: imported lamps shine in the game only after that. **Collision** made by a model's import settings comes over, and so do the changes made to colliders in the scene. **Seats** stand where the player really sits, facing the right way. A chair whose own file is missing keeps its place and gets a Seat. **Movement**: objects that move by themselves in Unity, like a fan or a lift, now move in a loop. Characters, and movement started by a script, do not come over. **Names** with accents, Chinese or special signs no longer leave empty objects after the map is opened again. **The report** names every script, light and animation that was left out. Unity scripts cannot run in Unreal: use the ready items or Lua. A world you imported before does not change by itself: import it again under a new name.
>
> **New in 0.6.0:** **One VR Realms window.** Everything the kit does now lives in one window with tabs, and it opens by itself with the editor (it is also under Tools → VR Realms). **Home** asks what you want to make. **Worlds** and **Avatars** each take you through five steps (a world: Start, Build, Check, Test, Publish; an avatar: Bring in, Prepare, Extras, Try on, Publish). **Items** has the ready items to drag into a level, **Learn** has the guides, and **Account** shows what is ready for uploads, testing and building. **Starter worlds.** Home has four worlds you can walk around in at once: Hangout, Club, Game arena and Holiday cabin. Pick one and it is yours to change. **Check with fix buttons.** The Check step lists what would stop a world or trip players up, and some lines have a button that fixes them. **Build and play** builds the world and opens it in the real game in one click. **Stop build** (red, at the bottom) stops a build that is running; an upload cannot be stopped. **Change an item without a new upload.** The Publish step can pick an item you already have on the Workshop: send a new version, or press **Save details only** to change its title, description, picture, tags or who can see it in seconds. **The preview picture** can be taken straight from the level view. The log is folded into one line at the bottom, with Show log and Export log. Your worlds, avatars and settings are untouched, and nothing changes for players.
>
> **New in 0.5.15:** **Dance lights.** Drag **Dance lights** from the Realms page (Activities) onto the middle of your dance floor, with its arrow toward the DJ. Every player's game hangs a club light show over it: a ring of moving lights that light up the floor and everyone dancing, soft beams in the air and two colour washes on the beat. Change it in the marker's tags: `VRDanceLights.Radius.470` (how far the ring is from the middle, 150 to 1000 cm), `VRDanceLights.Height.520` (how high it hangs, 250 to 1000 cm), `VRDanceLights.Heads.8` (moving lights, 4 to 8), `VRDanceLights.Bpm.125` (the beat, 60 to 170) and `VRDanceLights.Truss.1` (1 shows the metal ring the lights hang from, 0 hides it). The lights move to the fixed tempo you set, not in time with the song. A world has up to 16 real lights; a floor past that shows beams only. Standalone headsets show beams only. Players see the lights once their game has the update that carries them: today that is the alpha version of VR Realms.
>
> **New in 0.5.14:** **Activities you can place.** The Realms page has a new Activities group: Pool table, Arcade cabinet, Chess table, Checkers table and Bean bag. Stand one on your floor and the game puts its own activity there for everyone in your map, and it stays when players leave. Pick the arcade's game and the bean bag's style and colour in the marker's tag, as each item's tip says. Activities need the next VR Realms update: today they work on the alpha branch. **Import Unity world** now takes a zip of a Unity project, brings over ProBuilder walls and other meshes kept inside a scene, and puts the kit's Mirror where a world kept its mirrors switched off behind a button. **The Realms page's groups fold** open and shut, and remember which you closed. A marker switched to another kind of device no longer keeps its old tag.
>
> **New in 0.5.13:** **Import a Unity world.** The Workshop tab's Map section has an **Import Unity world...** button. Pick a .unitypackage (in Unity: Assets > Export Package, with Include dependencies ticked) or a Unity project folder, pick the scene and give the map a name. The kit makes a new map in `Content/VRRealms/Community/Maps/<Name>` with the world's meshes, materials and pictures, its lights as baked lights, its sky, fog, collision and spawn point. Scripts never come over. Common things are swapped for VR Realms items where they stood: a video player becomes a TV, and mirrors, pickups, portals, spawn points, seats and 3D text get the kit's own. A report lists what was left out, what was swapped and what to check. A map folder that already holds something is never written over. Then look the map over, build its lighting (Build > Build Lighting Only) and press Build Map Pak as for any map. Only bring over a world that is your own work or that you have the right to use. **Seat.** A new item on the Realms page (Movement): put it on top of a chair or bench, with its arrow the way the sitter faces. Players near it get a Sit button and stay seated until they press Jump. Seats work on the VR Realms alpha branch now, and for everyone with the next update.
>
> **New in 0.5.12:** **Bigger Steam Frame and Quest copies.** The headset copy of a map may now be 800 MB (it was 500) and the copy of an avatar 60 MB (it was 40). **Reflections.** The Workshop tab has a **Reflections** box above Build Map Pak. **Check** says how many of the map's materials could use High Quality Reflections and how many reflection captures the map has. **Turn on High Quality Reflections** ticks that box on them, so a shiny floor blends between captures instead of jumping from one to the next. It works on the selected actors, or on every mesh 3 m across or bigger when nothing is selected, and only on your own materials. **Swim zone.** A new item on the Realms page (Movement): players swim inside the box. **MetaHuman skin.** Make modular avatar now gives a MetaHuman's skin a softer skin material, and its eyes and teeth more shine. **Avatar files at the wrong size.** A .vrm, .glb or .gltf drawn far too big or far too small in its own file now comes in at a person's size.
>
> **New in 0.5.11:** **Cook folder.** The Settings page has a **Cook folder** row: it says where **Build Map Pak** and **Build Avatar Pak** cook your item before the pak is made (empty = `C:\DGCook`, as before). Pick a folder on another drive when C: is short of space; a DGCook folder is made inside the folder you pick (`D:\` becomes `D:\DGCook`), and Build only ever clears its own item folder in there. Keep the path short: Windows stops at 260 letters in a path and the cook makes deep folders. **Play Map** and **Play Avatar** are now as tall as Build, with their words in the middle. **Water Body Custom:** with the next VR Realms update (already on the alpha branch) the game draws one left at its default mesh; before it, the game drew nothing for it. For players on the current version, set its **Water Mesh Override** to a plane mesh, and put the water over a dip: shallow water over a floor looks clear. River and Ocean work as they are.
>
> **New in 0.5.10:** **Map money.** Your map can have its own money for a session (it is never VR Realms gold): drag **Map money** from the Realms page (Money group) and set what every player **starts with** and the **most a player can hold**. Weapon pads get a **Price**, and a new **Buy spot** is a box a player stands in to buy: a gun, health or armor, a door that opens, a channel that fires or a message to your script (with a sign, and **One time only** for a door).The Realms page warns when something costs money and the map has none. Lua scripts can use it too: `player:money()`, `player:give_money(n)`, `player:take_money(n)` and `vrr.on_buy` (Lua API level 3). **Hand fit** (Tools → VR Realms Hand Fit): a solid hand on the grabbable you pick, hand spots, **Snap to surface**, **Wrap fingers**, ready made hands and **Mirror**; **Bake** saves the grip on the item, and in VR the game pulls the item into the palm and bends the fingers the way you baked them. **Hold fit for desktop** (Tools → VR Realms Hold Fit): a mannequin alone with the item, Move and Turn handles, saved each time you let go. **Space** switches Move and Turn in both windows. A grabbable's Details start with a **Fit to hand: VR / Desktop** row. **Ball feel:** a ball has presets and rows for bounce, grip, weight, drag, gravity and top speed, plus **Grab reach** and the **desktop power bar**, and the scoreboard has its own **Scoring** group. **What your map still needs** is listed on the Workshop tab above **Build Map Pak**; Build writes it in its log and Upload asks once. **MetaHuman avatars:** each clothing mesh gets a slot of its own, the steps show in one line, and Make and Import ask for MetaHuman mode. The Lua money commands come with the full kit download (the quick update carries the kit plugin only), and they need the current VR Realms version.
>
> **New in 0.5.9:** **Ready items to drag into your map.** The **Place Actors** panel has a **Realms** page (it opens by itself when the kit starts; it is also under Tools → VR Realms Items, and behind the purple **Place items in your map** button of the Workshop tab): 33 ready items with a picture each, in groups (TV and music, Mirror, Drawing, Weapons, Gun match, Ball games, Movement, Map). Drag one into the level, or double click it, and it arrives set up. Sets arrive linked: **TV with control bar**, **Mirror with panel**, **Drawing set**, and a **Gun match starter** (rules, 8 respawn points, a scoreboard, 4 weapon pads). **A short Details panel:** select an item and you see its name, one sentence that says what it will do, and only its own settings. Everything else is under **Advanced** (Game mode, Match role, Movement mode and Game device wait there on things that are none of them; a setting that is in use always stays in sight). New ticks for what used to be typed by hand: **Flip the picture**, **Show my mesh in game**, **Hidden in game**, **Max players**. A TV has **Add a control bar**, a mirror has **Add a settings panel**, and a ball home picks its scoring zone with the eyedropper. **You see what is linked and what is missing:** a selected item shows a line to its partner, an item that will not work shows a warning over it, and the Realms page lists what the map still needs (a gun match with no respawn point, a control bar with no TV). **A failed upload opens a window** that says why, for example that the Steam app is not online. Old maps and markers work as before: a drop makes the same marker with the same tags, so nothing changes for the game. Also new, early: **Make Quest copies for all my items** on the Workshop tab's home page sends the headset copy of every item of this project that is already on the Workshop.
>
> **New in 0.5.8.6:** **Lua scripts can do much more (API level 2, Beta):** run code every frame (`vrr.on_tick`), look around with `vrr.trace`, read the player's head and hands and, in an Every player's machine script, their own sticks, triggers, grips and buttons. Call your Blueprint's functions whose names start with `Lua_` and get their outputs back (`obj:fn`); new Blueprint nodes **Send To Script** and **Get Script Value** talk the other way. Play Niagara effects and sounds, spawn your Blueprint actors, move, scale and attach them, and shoot with `vrr.projectile`. Make small panels in the world with text, bars and buttons (`vrr.panel`), and send messages between a script's copies (`vrr.send_host`, `vrr.send_all`, `vrr.send_to`). Effects, sounds and spawned Blueprints are listed on the new **VR Realms Script Assets** actor (only assets of your map's own folder). While you play your map, saving the script (in the window or in VS Code) restarts it with the new text. `vrr.log` now reaches the game's log file. ⚠ **These commands need the next VR Realms update** (the game that runs them is being tested now): start a script that uses them with `if not vrr.api or vrr.api < 2 then ... return end`; with an older game such a script sees `vrr.api` as nil. The Lua plugin is in the full kit download: the Creator Kit app updates it, or in VRR Updater press Verify files, then Repair.
>
> **New in 0.5.8.2:** **Fixed: the Quest copy reaches Quest players.** Upload sent the headset copy to vr-realms.com but then said it had failed, so the copy was never listed for Quest players. Press Upload again on an item you uploaded with 0.5.8 or 0.5.8.1 to send its Quest copy.
>
> **New in 0.5.8.1:** **The headset box is easy to see:** it sits in its own framed box with a heading, Standalone headsets (Steam Frame, Meta Quest), right above Build Map Pak and Build Avatar Pak, and says what a ticked box does. The Quest check in the Build log is a plain warning line now (it was marked ERROR although nothing had failed).
>
> **New in 0.5.8:** **A copy for the Meta Quest too, with a Quest check:** the box above Build Map Pak and Build Avatar Pak is now **Also build for Steam Frame and Quest (standalone headsets)**. The headset copy it makes is the one the Steam Frame uses and the one the Meta Quest version of VR Realms (being tested now) will use. **Quest check:** Build writes in the log what a standalone headset has to draw: for an avatar its triangles and materials (good up to 15,000 triangles; over 25,000 triangles or over 4 materials it is heavy, and Quest players see a stand-in body until they choose to show it), for a world its triangles, materials and moving lights that cast shadows. These are warnings only; Build never stops for them. **Smaller pictures for the headset copy:** it cooks pictures at 1024 px at most for an avatar and 2048 px for a world, so it downloads quickly; your PC copy is not changed. A headset copy may be 40 MB for an avatar and 500 MB for a world; a bigger one is left out and the Windows pak still builds. **Upload** also sends the headset copy to vr-realms.com for Quest players, right after Steam takes your upload. Your own Steam app proves the item is yours; nothing to sign in to. If that step fails, your Steam upload still counts. **Build for Windows only when you want a quick test:** untick the box and Build makes only the Windows pak, which is much quicker. The box is remembered for each item. Headset players do not get an item built without it, so Upload asks before it sends a build that has no headset copy (an upload without one also takes an earlier headset copy off the item). Tick it again before your real upload. **Fixed:** the Lua script window showed two scroll bars side by side and the outer one did not move; now there is one, and it works.
>
> **New in 0.5.7:** **The Lua script window works like a code editor:** line numbers; select several lines and press Tab (or Shift+Tab) to move them all in or out; **Ctrl+F** to find (Enter / F3 for the next one) and **Ctrl+G** to go to a line. **Suggestions as you type:** after `vrr.`, `world.` or `player:` it lists the commands that fit, typing part of a name (say `annou`) offers the whole command, and inside the brackets it shows how to call it. Tab or Enter puts it in. **Open in your own editor:** the Open in... button opens the script in VS Code, Notepad++, Visual Studio or any program you pick; when you save there, the text comes back into the window and the Script actor by itself while the window is open. In VS Code with its free "Lua" extension (by sumneko) the VR Realms commands are suggested too.
>
> **New in 0.5.6:** **Your maps and avatars on the Steam Frame:** VR Realms also runs on its own on the Steam Frame (its Android version), and Build now makes a second copy of your item for it (`<YourItem>_Android.vrrpak`, beside the Windows pak). One Upload sends both; Frame players get the Frame copy, everyone else the Windows pak as before. Nothing to install: no Android Studio, no Android SDK. If a Frame copy ever fails, Build still makes the Windows pak and says why. Older items reach the Frame when they are built and uploaded again. Lua scripts do not run on the Frame yet.
>
> **New in 0.5.5:** **Lua scripting for your worlds (Beta):** add a VR Realms Script actor to your map and write Lua for it: zones, buttons, timers, Realm Events, text, points, moving and hiding objects, and your own Blueprint events. **Open Script Editor** on its Details gives a window with Lua colours, a syntax check as you type and a list of tested starter scripts to click in. A script that runs too long or uses too much is stopped, never the game, and it cannot reach files, the web or the console. Scripts run in VR Realms 0.4.3 and later. Guide: https://vr-realms.com/docs/api-lua.html. The Lua plugins are two new folders (VRRealms/Plugins/LuaMachine and VRRealms/Plugins/VRRealmsScript): the Creator Kit app adds them when it updates, or in VRR Updater press Verify files, then Repair. **Weapon adjuster:** type /gripadjust in a Test of your map (desktop), slide and turn a held item until it sits right, press Bake, then **Paste playtest grip** on the item's Held in hand box. **New nodes Save Text (Local) and Load Saved Text (Local)** keep a short text per world and player on that PC.
>
> **0.5.4.4:** **Upload waits for Steam to be online:** if the Steam app is offline (Offline Mode, a lost connection, or your account signed in somewhere else), Upload waits up to a minute for it, then tells you in plain words what to do (Steam > Go Online, or restart Steam) instead of a bare Steam code. Other common Steam answers are explained too.

> **New in 0.5.4.3:** **Upload goes through the Steam app, tags included:** the files, title, description, preview AND tags go up in one step, and Steam is no longer signed out by the upload (no SteamCMD login needed; the old way stays as a setting). Upload asks for a MAP TYPE / AVATAR STYLE and an AUDIENCE tag and shows the tags before it sends. **Maps may be up to 1100 MB** (avatars stay 700 MB, 800 with parts). **Avatar Build ticks the material flags for you:** every material in your avatar's folder gets "Used with Skeletal Mesh", and "Used with Morph Targets" when the avatar has face shapes (a missing flag made faces or eyes go black or parts go missing in the game). **"AI Generated" Workshop tag** for avatars and maps (group MADE WITH AI), so players can filter for it. **New node Play Upper Body Animation On Player (Local)** (and Stop): attacks and gestures while walking. **Car box:** Bounce (how much a crash gives back) and your own wheel Anim Blueprint.
>
> **0.5.4.2:** **Drivable cars.** Drop a rigged car mesh into your map as a Skeletal Mesh Actor, tick Drivable car under Details > VR Realms, and players can sit in it and drive it. No Blueprint, no wheel assets, no Anim Blueprint: wheels are found by bone name (wheel, tire or tyre), the front of the mesh faces +X. The same box sets top speed, acceleration, brakes, steering, grip, suspension, weight, the driven wheels and the engine sound, and says whether the mesh is ready to drive. The Drivable Car item in the Item list is a ready-made sedan. Cars need the next VR Realms update: they work today on the alpha branch, and not yet for players on the default branch. Guide: https://vr-realms.com/docs/maps-cars.html
>
> **0.5.4:** **Your own dares.** The Workshop panel has a Dares box under Change note: give up to 3 dares a title and a hint, and the kit makes each one's id. Press Copy tag and put that tag on any actor: a player who walks into it finishes the dare. Or call the new node Complete Dare (Local) with the id. Upload sends them; after review players find them on the Creator dares tab of the Dares page. They pay players gold, and you earn a little each time someone new finishes one. Also new in the Item list under Weapons: AS-97 Pad (a heavy pistol) and Grenade Pad.
>
> **0.5.3.2:** **Water.** The kit turns on Unreal's Water plugin, so Place Actors lists the Water Bodies (Lake, River, Ocean) with no plugin to find. Build ships a map with water as it is: VR Realms draws the Water plugin's own materials from its game update of October 29, 2026 (an older game shows the water as a grey grid). In VR a lake costs far less than an ocean.
>
> **0.5.3:** **Open World maps work.** A map made from the Open World template (World Partition) used to show up empty in VR Realms. Build Map Pak now makes a normal copy of it, named after your map with _VRR at the end, with every actor and the landscape, and ships that. Keep editing your own map: every Build makes the copy again.

---

## Quick Start

**Easiest:** the [Creator Kit app](https://github.com/crazysketch/VRRealmsCreatorKitApp/releases/latest) does steps 1 to 3 for you and keeps the kit up to date.

1. Install **Unreal Engine 5.8** (Epic Games Launcher)
2. Unzip the kit somewhere with a short path
3. Open `VRRealms/VRRealms.uproject`
4. The **VR Realms** window opens with the editor (it is also under **Tools → VR Realms**)
5. Open **Account** and see that Uploads, Testing and Building are ready (keep the Steam app open and signed in)
6. On **Home**, pick a starter world or start an avatar, and follow the five steps to Publish

Full details → [The VR Realms window](https://vr-realms.com/docs/ugc-tools-panel.html)

---

## Avatars

- **Import avatar file** (Avatar page, under Skeletal mesh): pick a **.unitypackage**, a **.zip / .rar / .7z** download, an **.fbx**, a **.vrm** or a **.glb**. The kit unpacks it, finds the avatar in it and brings it in with the game's own converter: each part gets the material its avatar's own prefab gives it, its pictures come along, and parts the avatar keeps off stay off. It lands in its own item folder and is picked for you. Then **Build Avatar Pak** and **Play Avatar**. Guide → [Import an avatar file](https://vr-realms.com/docs/avatars-import.html)
- Standard UE4 / UE5 mannequin skeletons work out of the box
- Other humanoid rigs → **Build** works the bones out from the shape (no separate Prepare step)
- Physics for hair, tails, ears, etc. is added automatically when needed; **Advanced → Remove physics** if you want a still avatar
- Extra bones (hair, tails, wings…) are supported on UE4-style rigs
- Hands with no finger bones, or too few (a mitten hand from an auto-rigger), still Build: the kit finds the two hands by their bone names. The avatar works and can grab, but its fingers will not curl, and Build says so
- Heavy cloth is refused: max **1,500 simulation particles** per clothing asset. Simulate a low-poly copy or remove the clothing data
- Decorations that hang in front of your face without being attached to the head (a card, banner or collar piece on its own bone) are hidden from **your own** first-person view. Everyone else, and your mirror, still see them. Build lists what it hid (needs VR Realms 0.1.7)
- **Face shapes:** picking a mesh now shows a **Face:** line that names the morph target the game opens when you talk and the one it closes to blink, or says that none was found. The game goes by the shape's **name**: `MouthOpen`, `JawOpen`, `viseme_aa`, `AA`, VRoid's `Fcl_MTH_A`, or the aa viseme of an avatar brought over from another VR app for the mouth, and any name with `Blink` in it for the eyes. It moves one mouth shape; other visemes are not used (`AA` and the brought over aa viseme need VR Realms 0.2.4 or later)
- **Looks** (optional): several texture sets in one avatar. Open **Optional: Looks** on the avatar page, add a look, and pick a material or textures for each part of the body. A look is a folder beside the avatar's mesh, `Looks/<Name>/`, and Build packs every look with the avatar. Players choose a look in game (needs VR Realms 0.3.0). Guide → [Looks](https://vr-realms.com/docs/avatars-looks.html)
- **Parts and outfits** (optional): pieces a player can change. Open **Optional: Parts**. A piece is a skeletal mesh (hair, a torso, legs, shoes), a slot wears one piece or none, and sets of pieces are saved as named outfits. A piece that is not skinned to the body (wings, a tail, a hat) is placed on one bone with the handles in the 3D view. In a modular pack the head is usually the only mesh with the whole skeleton: pick the head as the avatar's mesh and add everything else as pieces. Players change pieces and outfits in game (needs VR Realms 0.3.0). Guide → [Parts and outfits](https://vr-realms.com/docs/avatars-parts.html)
- **MetaHuman** (optional): open **Optional: MetaHuman → Avatar**, pick the Blueprint of an assembled MetaHuman and press **Make modular avatar**. The body leads, the face is worn as a piece with 51 named shapes (talking, blinking, gaze, face tracking), and outfit, hair and a cape become pieces in the Parts box. Every material is drawn into plain textures the game can show. **Start MetaHuman mode** restarts the kit for one session in Shader Model 6 with Epic's MetaHuman tool switched on: make the MetaHuman and press the button there (it needs a DirectX 12 graphics card). Assemble as **UE Optimized**, which gives the hair its cards. The face moves and the sleeves are right in game from VR Realms 0.3.2. A **.mhpkg** from Epic's MetaHuman tool (a character, or an outfit for one) comes in with **Import MetaHuman package (.mhpkg)...** in MetaHuman mode. Guide → [MetaHuman](https://vr-realms.com/docs/avatars-metahuman.html)
- **Textures are built at 2048 px at most.** Build Avatar Pak builds every bigger texture in the avatar's folder at 2048 px and the log says how many. Your imported image is kept. Avatars only, map textures are not touched
- **Play Avatar** runs the real game with your built avatar on you, before you upload (needs the current VR Realms update)
- A UE4 / UE5 mannequin avatar with a twisted neck or limbs: **Advanced → Map Community Rig**, then Build again

Full details + troubleshooting → [Build an Avatar](https://vr-realms.com/docs/workshop-avatars.html)

---

## Maps

1. Make your level and place a **PlayerStart**
2. In the **VR Realms** window open **Worlds** and pick your level in step 1 (or start from a starter world on Home)
3. Follow the steps: **Build Map Pak**, Check, Test, then fill in the info and upload in **Publish**

Interactables (screens, mirrors, weapon pads, game modes and more) wait on the **Realms** page of the **Place Actors** panel: drag one into your level and it arrives set up, then select it for its few settings. They are still `BP_VRItemMarker` actors with tags, so old maps work as before.
Want game logic? See the [Scripting API](https://vr-realms.com/docs/api.html) for the allowed nodes.

**Sticks, buttons and things you drive (needs VR Realms 0.2.4):** read a player's sticks and triggers with
**Get Input Axis** and **Get Action Amount**, take over their controls with **Start Controlling**, and buzz a hand with
**Vibrate Controller**. You name an action, never a key, so it works on a headset, a keyboard and a gamepad, and follows
the player's own bindings. Walkthrough → [A remote control car or a boat](https://vr-realms.com/docs/api-scenarios.html#remote-control).
Tap, hold and double tap, **On Player Controlling Changed** and **On Control Action** are events of the **Realm Input Events**
component: add it to your Blueprint beside Realm Events. (Kits 0.4.27 and 0.4.28 had them on Realm Events. A map built
with one of those two kits that uses Realm Events must be built again with this kit.)

**Sounds and the players' volume sliders:** select an Ambient Sound → Details → **VR Realms → Volume slider** and pick
Music, SFX, Ambience, Dialog or TV / Media. Left "Not connected", only the Master slider turns it down. Sounds played
from a Blueprint: set the audio component's **Sound Class Override**, or the sound asset's own **Sound Class**, to one
of `/Game/VRRealms/Sounds/SC_Music`, `SC_SFX`, `SC_Ambience`, `SC_Dialog` or `SC_Media`. Map validation lists every
placed sound still on Master only. (The preview in the editor always plays at full volume.)

**Props that go back to their spot:** on a Grabbable mesh, tick Details → **VR Realms → Returns to its spot**. If players
leave it somewhere else and nobody holds it, it dissolves and materializes back where you placed it after the time you
set (60 seconds unless you change it). Everyone sees it. Good for drinks, tools, anything that should not end up scattered.

**Held in hand (early):** on a Grabbable mesh, tick Details → **VR Realms → Held in hand**. Tick **Preview** and pick a
**Preview body** (any skeletal mesh with `hand_r` and `hand_l` bones, your own avatar included). The body stands beside
the item with a copy of it in its hand. Move the copy until it sits right: the grip is saved on the item. **Hand** chooses
right, left or either, **Hold animation** is optional, **Clip time** shows any moment of it, **Start again** forgets the
grip. In game since VR Realms 0.3.0, desktop players first: E puts the item in the hand the way you placed it.
VR players grab as before. A Hold animation and the skeleton it was made on must be inside your map's folder.

**Gun matches (the new parts need VR Realms 0.3.3):** drag the **Gun match starter** from the Realms page (rules, respawn points, a scoreboard and weapon pads in one drop), or drag them one by one: **Rifle pad**, **Pistol pad** or **SMG pad** for guns, and **Health pickup** or **Shield pickup** for a heart (50 health, back after 20 seconds) or a shield (50
shield points, back after 30 seconds) that sits on the floor under the marker. Taking a gun from a pad costs a little gold in game. A map
that is also a place to hang out: draw a Trigger Box around the match and set its **Match role** to **Match area (arena box)**. Inside it the
guns work, a gun carried out of it dissolves and shots stop at its walls. A map that is all match needs none.
Walkthrough → [Deathmatch](https://vr-realms.com/docs/modes-deathmatch.html)

Full details + troubleshooting → [Build a Map](https://vr-realms.com/docs/maps-build.html) · [Interactables](https://vr-realms.com/docs/interactables.html)

---

## Updating an item

After the first successful upload the **Workshop ID** is filled in automatically.
Leave it there: the next upload updates the existing item instead of creating a new one.

Title, description, preview and Workshop ID belong to the item you picked: each avatar and each map keeps its own, and they
come back when you pick it again. **New avatar** and **New map** start with an empty form. If the Workshop ID in the form is
also saved with another item of yours, Upload asks before it replaces anything.

**Tags:** when updating an item, tags are applied *before* the upload while Steam is still connected. For a brand-new item they are applied afterwards; if Steam refuses, sign out of the Steam app and back in, then press Set Tags again.

---

## Important rules

| Rule | Why |
|------|-----|
| **UE 5.8 only** | Required by the kit |
| Keep the kit's `Config/DefaultEngine.ini` | Wrong renderer settings = black eye / broken materials |
| **Do not enable Nanite** | VR Realms uses the forward renderer; Nanite meshes become invisible |
| Bake lighting | Lumen does not run in the game |
| Max pak size | **700 MB** (800 MB for an avatar with parts) |
| One Community folder = one Workshop item | Forever. Do not reuse a folder for a different item |

---

## FAQ / Common errors

If it's not listed here, ask in [Discord](https://discord.com/invite/qMZ7gZzg6A).

| What you see | What it means / what to do |
|---|---|
| 🟠 **NEEDS MAPPING — not an Unreal mannequin rig** | Your rig uses its own bone names (e.g. `Hips`, `Spine`, `Left arm`). That's fine — press **Build Avatar Pak** and it maps the skeleton by its shape automatically. No renaming or re-rigging needed. (Older kits showed this as red "BLOCKED … missing core bones" — same fix: just press Build.) |
| **"…carried a ×100 scale — fixed automatically"** | Nothing to do. The FBX was exported from Blender in metres (its default), and Build rewrote the skeleton at the right scale for you. Your avatar's shape doesn't change. |
| **Bone '…' has a scale of 100.00 baked into the skeleton** | Build couldn't fix this one automatically (usually a mesh with several LODs, or a bone scaled unevenly). In Blender: Scene Properties → Units → **Unit Scale = 0.01**, select the armature and all meshes, press **S, 100, Enter**, then **Ctrl+A → Apply → Scale**. Export the FBX again and reimport the mesh from the new file. |
| **"Hands found by NAME"** + WARNING: this rig has no finger bones (or too few) | Build could not find the hands by their shape (a hand normally has 3 or more finger chains under it), so it used the bones named as the left and right hand. The avatar works: body, arms, legs and head move normally and it can grab, but its fingers stay stiff. For moving fingers, rig it again with a full set of finger bones. |
| **Could not find two hands on this rig** | The hands have no fingers (or only one or two finger chains) and the bone names do not say which bone is the left and the right hand. Rig it again with fingers (start from a mesh that has no skeleton, or the auto-rigger keeps the old bones), or name the two hand bones so they contain `hand` and `left` / `right` (or end in `_l` / `_r`), then reimport and Build again. |
| WARNING: forearm twist bones carry almost no skin weight | Wrists will pinch into a "bow-tie" in game. Paint weight onto the lowerarm_twist bones in your 3D tool, then re-upload. |
| TOO EXPENSIVE: cloth over 1,500 particles | Simulate a low-poly copy of the garment, or remove the clothing data (the garment stays as normal skinned geometry). |
| WARNING: cloth that will NOT move in game | The clothing data exists but is not applied to any part of the mesh. Open the mesh → Clothing tab → select the section → Apply the clothing data, or re-import the original mesh, then Build again. |
| The map is currently open in the editor | You can't build the level that's open. Switch to a different level, then Build again. |
| **"Level: … taken from the pak being uploaded"** | Nothing to do. Upload reads which level is inside your built pak and tells the game to load that one, so you never have to type or re-pick it. |
| **UPLOAD STOPPED — the built pak has no level in it** | The pak in your staging folder has no map in it (usually an old or unfinished build). Pick your level, press **Build Map Pak**, then **Upload** again. |
| BUILD STOPPED: enter an item name first | Item name box is empty. Type a name (letters, numbers, underscore only). |
| Cook seems frozen for minutes | Normal during shader compilation. Actually stuck = 5+ min with no new log lines. |
| Build fails: file in use | Close the model's `.fbx` in your 3D tool or the mesh editor before building. |
| UPLOAD FAILED + SteamCMD output | One-time Steam login was never done, or Steam Guard expired. Go to Settings → Steam Login and do it again. |
| SteamCMD exit code 9 | Steam rate limit on new items (~10-15 per day). Wait, or update an existing item instead. |
| Pak is too large (max 700 MB, 800 MB for an avatar with parts) | Lower texture resolutions or remove unused assets, then rebuild. |
| A map with a Realm Events component fails to load, or the game closes while it loads | The map was built with kit 0.4.27 or 0.4.28. Update the kit, press **Build Map Pak** again, upload again. |
| A Blueprint shows an error on On Player Action Tap, Hold or Double Tap after updating the kit | Those events moved to the **Realm Input Events** component. Add it beside Realm Events and bind the events there. |
| An avatar with parts shows only a head in game | Parts need VR Realms 0.3.0 or later. Update the game. |
| A MetaHuman avatar's face does not move in game, or a sleeve shows spikes at the wrist | Both are right from VR Realms 0.3.2. Update the game. |
| The head in Epic's MetaHuman tool is grey | The kit draws like the game (Shader Model 5) and that tool needs Shader Model 6. On the avatar page open **Optional: MetaHuman → Avatar** and press **Start MetaHuman mode**. |
| Epic's MetaHuman tool seems stuck at its rig step | The first time, it opens an Epic sign in page in your browser and waits for it. Finish the sign in there. |
| A MetaHuman avatar has no hair | The game cannot draw hair strands. Assemble the MetaHuman as **UE Optimized** so the hair has cards, then press **Make modular avatar** again. |
| One of my Workshop items turned into another avatar after an upload | Kits before 0.4.30 kept the last item's Workshop ID in the form. Update the kit, pick the right avatar, check the Workshop ID box and upload it again. |
| Build says there is no Nav Mesh Bounds Volume | Advice only, the build goes on. VR players who move by Teleport, Point to Walk or Out of Body land only on a nav mesh, and the game's own fallback can also land them on roofs and props. **Place Actors → Volumes → Nav Mesh Bounds Volume**, scale it over every floor players walk on, press **P** to see it, then Build again. |
| Players are a flying camera in your map, or Build warns about the GameMode Override | **Window → World Settings** and set **GameMode Override** to None. VR Realms brings its own game mode; the game modes of a map are its VRGame tags. |
| Grass or small stones on a landscape show black in game | Open each landscape grass type and tick **Use Landscape Lightmap**, build lighting, then Build Map Pak again. Build lists the grass types that need it. |
| Build stopped: "Still non-conforming after the fix-up" on a skeleton with a virtual bone | Fixed in kit 0.4.29. Update the kit and Build again. |
| UE4 / UE5 mannequin avatar has a twisted or broken neck, arms or legs in game | The rig uses mannequin bone names but its bones are rotated differently. Press **Advanced → Map Community Rig**, then Build again. |
| Upload stops with "Steam did not upload anything" | SteamCMD has no saved login for the Steam user in the panel. Put your own Steam login name in the Steam user box (not a placeholder), click **Steam Login (one time)** if it is new on this PC, then Upload again. Kits before 0.4.32 said UPLOAD COMPLETE here although nothing went up. |
| Import avatar file says the avatar stands many metres tall | That is the size its file gives it. If it is meant to be person sized, scale the mesh in Unreal before Build. |
| Import avatar file left a piece out | A modular avatar's pieces that replace the ones worn at first (another hairstyle, another jacket) stay out of the one mesh, as the game shows it at first. The log names them. To keep every piece, type `vrr.Kit.ImportAvatarAllPieces 1` in the console and import again. |
| Morph target sliders work in the mesh editor, but the mouth or eyes don't move in game | The game only moves a shape whose **name** it recognises. Pick the mesh in the Workshop panel and read the **Face:** line: it names the shapes the game will use, or says none was found. To fix it, open the mesh, right-click the open-mouth shape in the Morph Targets list → **Rename** → `MouthOpen` (and `Blink` for closed eyes), save, then Build and upload again. |
| Avatar shows as the default body (Quinn) | Game rejected the mesh. Usually means it skipped the kit's checks. Validate in the kit, then Build + Upload again. |
| Avatar or face is plain grey | Older kits packed materials wrong. Update the kit, Build again, re-upload. |
| Water ripples (or another moving material) work in the editor but are still in game | The material uses one of Unreal's engine textures, and the game only carries the few it uses itself. Update the kit to 0.4.28 or later and press **Build Map Pak** again: Build copies the texture into your map's folder (look for `copied` in the build log). Then upload again. |
| FBX props in a map are plain grey in game | Kits before 0.4.28 did not pack the material every FBX import depends on. Update the kit, Build again, re-upload. |
| A lake or ocean made with Unreal's Water plugin shows a grey grid in game | The Water plugin's materials are not in the game. Use a plane with your own water material instead. |
| Black in the right eye / grey checkerboard materials | Renderer settings drifted from the kit. VRR Updater → Verify files → Repair, then rebuild. |
| Steam refused the tag update: access denied | The Steam app is signed into a different account than the one that uploaded. Sign the Steam app in as the uploader, then Set Tags again. |
| EResult 3 while setting tags | Steam servers unreachable. Make sure Steam is online. The kit retries once on its own. |
| Build refused: Blueprint uses Execute Console Command / Open Level / Quit Game / … | Those nodes affect the whole game, not just your map. Remove them and Build again. Allowed nodes are on the Scripting API pages. |
| A node from this kit does nothing in game | Matching game update isn't out yet, or the player is on an older version. Nodes marked *next* on the docs need the matching VR Realms update. |
| A mirror on a wall shows grey or the room behind the wall | Add `r.AllowGlobalClipPlane=True` under `[/Script/Engine.RendererSettings]` in `VRRealms/Config/DefaultEngine.ini` (a fresh kit download has it), then rebuild the map. |

---

## Updating the kit

Run **VRR Updater** (`VRRUpdater.cmd`). It installs the latest release, then runs **Verify files** so drifted settings are caught. Repair is a separate button that backs up first. Your maps and avatars are never touched.

What changed in each version → [Release notes](https://github.com/crazysketch/VRRealmsCreatorKit/releases)

---

## Credits & Third-party

This kit uses **[KawaiiPhysics](https://github.com/pafuhana1213/KawaiiPhysics)** by [pafuhana1213](https://github.com/pafuhana1213) for soft-body / bone-chain physics on avatars (hair, tails, ears, cloth, etc.).

**All rights to KawaiiPhysics remain with its author under the [MIT License](https://github.com/pafuhana1213/KawaiiPhysics/blob/master/LICENSE).**
We only use it; we do not claim ownership of it.

**Import avatar file** reads FBX files with **[ufbx](https://github.com/ufbx/ufbx)** by Samuli Raivio, under the MIT License. Its notice is in `VRRealms/Plugins/VRRealmsCreatorKit/THIRD-PARTY-NOTICES.txt`.

**Import Unity world** unpacks large packages with **[zlib](https://zlib.net)** by Jean-loup Gailly and Mark Adler, under the zlib License. Its notice is in the same file.

The kit itself is © 2026 Sketchy Realms. See [LICENSE.md](LICENSE.md): use it to make VR Realms content, keep what you make, don't redistribute the kit.

---

## Links

- **Website & full guides** → [vr-realms.com](https://vr-realms.com)
- **Releases / downloads** → [GitHub Releases](https://github.com/crazysketch/VRRealmsCreatorKit/releases)
- **Help** → [Discord](https://discord.com/invite/qMZ7gZzg6A) · [Forum](https://vr-realms.com/forum/public/)

> This is an **alpha** kit. Always grab the newest release before starting a big project.
