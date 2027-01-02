# Changelog

## Unreleased

### Loader and cache
- `ab5ef0e` Renamed the local cache folder from `aerov4/` to `koreanv4/` and the notification and warn labels to `KoreanV4`. Raw URL paths are unchanged. Delete the old `aerov4` folder once.

### Bedwars killaura (`games/6872274481.lua`)
- `c4a9e5b` The angle cone now applies to the sticky and grace target, through one `validTarget` gate (alive, in reach, inside the cone).
- `3d0d40a`, `1c11296` Air Hits toggle and Air Hit Chance slider (default 100%). When on and the target is airborne, targets up to 2 studs past attack range are accepted, rolled per swing.
- `ca26848` Attack range default and maximum are 40. Swing range is 24.
- `d59f32a`, `0979a66` The paced readout shows `sent N/10s · dropped M`. Each refused slot is logged once and tallied by gate: busy or down, no swing, no target, no weapon, no character, range, claw, token, remote.
- `3eb58de` Swing only is hidden while custom hitreg is on, since paced hitreg ignores it.
- `e191a16` Sent-per-10s counter on the readout.
- `b269bc0`, `f33a8ac`, `7cd25a1` Reach probe added, restored, and removed. It is not in the current build.
- `942cbd5`, `d7ae92c` Range caps raised to 50, then 40, then the reach changes were removed. The current values are in the ca26848 entry.
- `f2a5472`, `4c2b60e` L2 as an attack input was added and reverted. The held check is mouse 1 or R2 only.

### Bedwars AimAssist (`games/6872274481.lua`)
- `9237453`, `f9c739a` Shake toggle and Shake Amount slider. Applies a random camera offset per frame while aim assist is pulling. Default 8 tenths of a degree.

### Bedwars AutoClicker (`games/6872274481.lua`)
- Mobile branch handles R2 like the desktop branch. Releasing the mouse no longer stops a held R2. Block placement timestamp is nil-guarded. (`3d0d40a`)

### Bedwars Legit and Utility (`games/6872274481.lua`)
- `5156828` CrossHair in the Legit tab. Styles: PC, Shiftlock, Mobile, Turret, Image (rbxassetid number). Adjustable size, gap, and color.
- `dc8ece5` CrosshairPlace in Utility. Places the held block at the crosshair while attack is held. CPS slider.
- `ecc6f9c` AutoRagnar in the Kits category. Gated shell: the Ragnar kit id and ability hook are not yet filled in, so it does nothing.

### Universal (`games/universal.lua`)
- `57294b9` Shake toggle and Shake Amount slider in the AimAssist. Adds a bounded mouse wobble in pixels while aim assist is pulling.
- `c4dd388` Fixed the Face target block: an undefined `root` caused an error every frame, and a cone miss returned from the whole killaura.

### Open
- Universal killaura cone check still uses `.Unit` on a zero vector for targets directly above or below (NaN, passes the cone).
- Paced hitreg results are unverified in-game. The readout shows whether the client sends the slider rate; the server's acceptance rate is not known.
