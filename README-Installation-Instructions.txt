***coded and written by google AI mode (with some edits for clarity by me)***


---Veyra 2.2.6 compatibility note at the bottom---


Adaptive Asymmetric Inverse Vignette (AdaptiveInverseVignette-v9.fx)

-

An HDR-native (HDR10 PQ / scRGB / SDR aware) ReShade shader designed to automatically counteract heavy, asymmetric, and dynamic in-game vignettes—specifically tuned for GTA VI running through Veyra via capture card, while easily adaptable to any PC or console game.

Unlike static vignette removers, this shader operates in linear light (nits) and uses temporal state buffers to:
 *Remove always-on on-foot vignetting with asymmetric top/bottom falloff.
 *Automatically detect high-speed driving vignettes and apply both a targeted corner/edge lift and a subtle full-screen exposure boost without needing manual hotkeys.
 *Track time-of-day vignette shifts (smoothly drifting from top-biased morning/daytime vignetting to bottom-biased late-evening/night vignetting) using a bottom-edge gradient detector + dark-sky backup with slow inertia so dark daytime interiors don't cause false triggers.
 *Exclude letterboxed cinematics automatically so cutscenes aren't over-brightened.
 *Protect HDR highlights with a reverse-exponential taper knee and hard peak nit ceiling so shadows and midtones lift cleanly while the sun, sky, and specular highlights stay locked under your TV's tone-mapping target (e.g., 1,000 nits) and true `0.000000` OLED blacks remain untouched.


---


Veyra + ReShade Permanent Symlink Setup Guide

-

Download and install Veyra from https://github.com/Likely7/Veyra-NRVideo/releases/tag/v2.2.5 - scroll down to assets at the bottom of the page, choose the correct AMD/NVIDIA-win64-portable.zip, use google ai to help you set it up if needed. Close Veyra before installing ReShade.

-

Veyra 2.2.5+ cleans up untracked files inside its \app folder during updates and when starting the program. Storing your ReShade files in a separate folder (such as "C:\ReShade\Veyra" or anywhere that won't need to be moved) and symlinking `dxgi.dll` and `ReShade.ini` into Veyra's *app* folder prevents it from removing the ReShade files.

-

Download `AdaptiveInverseVignette-v9.fx` and `ReshadePreset.ini` from my GitHub

-

* Step 1: Install ReShade like a normal pc game

1. Download the ReShade installer from https://reshade.me (addon support or normal doesn't matter for this)
2. Run the installer, select `veyra.exe` (located in "C:\Users\***USER NAME***\AppData\Local\Programs\Veyra (NVIDIA)/(AMD)")
3. Choose Microsoft DirectX 10/11/12
4. On the effect packages screen select the following (or click the check all box twice to select all)
   - Standard effects - (default selected)
   - Reshade_HDR_shaders by Lilium - (for HDR Analysis, Tone Mapping, Black Floor Fix, HDR CAS, and Blue Noise Dithering)
   - qUINT by Marty McFly - (for Lightroom and Delc_Sharpen)



* Step 2: Move ReShade files to a safe directory *where they will stay, do not move them*

1. Create a permanent folder outside of Veyra, example: "C:\ReShade\Veyra"
2. Move or cut and paste the following from "C:\Users\***USER NAME***\AppData\Local\Programs\Veyra (NVIDIA)/(AMD)" into "C:\ReShade\Veyra"
   * `dxgi.dll` - (the ReShade hook)
   * `ReShade.ini` - (the Reshade program settings file)
   * `ReshadePreset.ini` (the ReShade preset file, can just be deleted from here, it will be overwritten by mine)
   * The entire \reshade-shaders folder
3. Move my downloaded `ReshadePreset.ini` into "C:\ReShade\Veyra"
4. Move my downloaded `AdaptiveInverseVignette-v9.fx` into "C:\ReShade\Veyra\reshade-shaders\Shaders"



* Step 3: Optional — Fix `qUINT_lightroom.fx` 8-Bit Color Banding in HDR

By default `qUINT_lightroom.fx` uses an 8-bit (RGBA8) internal LUT, which can cause faint RGB rings around bright HDR gradient highlights like the sun. Upgrading it to 16-bit float (RGBA16F) reduces this and pairing it with lilium's blue noise dithering almost completely removes any remaining sky gradient banding.

1. Right click `qUINT_lightroom.fx` and open it in regular old Notepad (located at "C:\ReShade\Veyra\reshade-shaders\Shaders\qUINT\qUINT_lightroom.fx")
2. Search (Ctrl + F) for RGBA8 and change the 2 instances of RGBA8 to RGBA16F
3. Save the file



* Step 4: Create Symlinks into Veyra's \app Folder

1. Open **Command Prompt as Administrator**
2. Individually run each command below to link `dxgi.dll` and `ReShade.ini` into Veyra's \app folder: (change "C:\ReShade\Veyra..." to your created safe directory location, and NVIDIA to AMD, if they're different)

   mklink "%LocalAppData%\Programs\Veyra (NVIDIA)\app\dxgi.dll" "C:\ReShade\Veyra\dxgi.dll"

   mklink "%LocalAppData%\Programs\Veyra (NVIDIA)\app\ReShade.ini" "C:\ReShade\Veyra\ReShade.ini"

3. Confirm both return "symbolic link created for ...". In Veyra's \app folder there should now be the dxgi.dll and ReShade.ini files with .symlink as their type



* Step 5: Configure ReShade Search Paths

1. Launch Veyra and open the ReShade overlay with the Home key
     Veyra also uses the Home key - press Home and both menus open, click the ReShade `Settings` tab and change the Overlay Key.
     I recommend changing it to Scroll Lock, and having Effect Toggle set to Pause Break.
     To change them - left click the word and then press the desired key, pressing backspace removes the hotkey.
     You can also set individual effects to have hotkeys, to change them you right click the effect name in the `Home` tab.
     I have the sharpening effects set to [, the rest of them set to ], HDR analysis tool is \, and the debug bars for the vignette effect on numpad *
2. In the `Settings` tab link the effect and texture search paths to your safe directory
   The trailing ** is required so subfolders load
     Effect search paths: C:\ReShade\Veyra\reshade-shaders\Shaders\**
     Texture search paths: C:\ReShade\Veyra\reshade-shaders\Textures\**
3. On the Home tab, select my ReshadePreset.ini from "C:\ReShade\Veyra\" then click Reload at the bottom.



* Step 6: Configure the peak brightness to your tv

By default at 1000 nits the game has spots where it hits over 1100, this reshade preset is calibrated to 1000 nits with the in game settings at default 1000, 50, 50. The game's default HDR is bad, somehow they managed to make it too bright, too dim, and not dark enough. i fixed it by lowering the black floor, boosting the shadows and midtones, and making the peak brightness roll off closer to sdr while still retaining specular highlights. 

1. Set the in game peak brightness to whatever your monitor is
2. Uncheck then ReCheck `AdaptiveInverseVignette` to pull it up on the panel below
3. Set Hard Peak Ceiling (Nits) to your monitor's peak brightness
4. Find some bright lights and press \ to bring up the HDR analysis tool, move around until you find the highest Max reading
   the clear sky sun should be ~8% lower than your monitor's peak, ex. 1000 monitor = 920 sun , 700 = 625
   night time twinkles and reflections have specular highlights that are right around the desired peak
5. on the ReShade `Home` tab uncheck then recheck `Lilium's tone mapping` to bring it up in the panel below
6. find Target Luminance and adjust it down until the HDR analysis tool's Max reading is at the desired value



* Step 7: Enjoy the view





---





Adaptive Inverse Vignette Settings Reference guide

-

If you want to change the vignette, everything is detailed below *completely written by google AI mode*

-

### 1. Base Vignette (On-Foot)
Controls the always-on baseline edge lift applied during normal on-foot gameplay.
* **Base Edge Lift (Stops)** (`1.00`): Always-on exposure lift at the outer screen edges in stops (`0.0` = off, `1.0` = 2x brightness).
* **Base Center X** (`0.500`): Horizontal center of the radial mask (`0.500` = dead center).
* **Day Base Center Y (Top-Biased)** (`0.510`): Vertical center of the radial mask during daytime. Values above `0.500` shift the bright center downward, increasing lift toward the top of the screen.
* **Evening/Night Base Center Y (Bottom-Biased)** (`0.300`): Vertical center of the radial mask when late-evening/night bottom vignetting is detected. Values below `0.500` shift the bright center upward, concentrating lift toward the bottom of the screen.
* **Base Inner Radius** (`0.58`): Distance from the center where edge lifting begins (`0.0` = center, `1.0` = edges).
* **Base Falloff Softness** (`0.42`): Width of the feathering transition from the inner radius to full edge strength.

### 2. Driving Vignette (Adaptive Extra)
Controls the additional brightness and corner lift blended in automatically when high-speed driving vignetting is detected.
* **Driving Overall Screen Boost (Stops)** (`1.50`): Full-screen exposure lift (modulated by the driving detector and highlight taper) to counteract global screen dimming at high speed.
* **Extra Driving Edge Lift (Stops)** (`3.75`): Additional exposure stops added to the outer vignette mask on top of `Base Edge Lift` when driving.
* **Day Driving Center Shift Y** (`0.075`): Vertical offset added to the mask center while driving during the day (`positive` = shifts center lower).
* **Evening/Night Driving Center Shift Y** (`-0.080`): Vertical offset added to the mask center while driving in the evening/night (`negative` = shifts center higher to target bottom-heavy night vignettes).
* **Driving Inner Radius** (`0.45`): Inner radius of the vignette mask at 100% driving detection.
* **Driving Falloff Softness** (`0.70`): Feathering width of the vignette mask at 100% driving detection.

### 3. Asymmetric Shape
Shapes the radial mask independently across top, bottom, horizontal edges, and diagonal corners.
* **Day Top Edge Reach Multiplier** (`1.80`): Scales how aggressively the mask pulls down from the top edge during daytime.
* **Day Bottom Edge Reach Multiplier** (`1.20`): Scales how aggressively the mask pulls up from the bottom edge during daytime.
* **Evening/Night Top Edge Reach Multiplier** (`3.00`): Top-edge reach multiplier blended in during evening/night mode.
* **Evening/Night Bottom Edge Reach Multiplier** (`2.00`): Bottom-edge reach multiplier blended in during evening/night mode.
* **Horizontal Aspect Multiplier** (`0.90`): Adjusts left/right reach relative to vertical reach (`< 1.0` widens the bright center horizontally for 16:9 screens).
* **Diagonal Corner Boost** (`0.03`): Adds extra reach specifically into the four diagonal corners without over-lifting the top or bottom center.

### 4. HDR Highlight Protection
Prevents shadow/midtone edge lifts from blowing out bright skies, sun discs, or neon highlights.
* **Highlight Taper Knee (Nits)** (`146`): Luminance threshold (in nits) where the reverse-exponential gain curve begins tapering off toward `1.0x`. Lower values protect bright skies more aggressively; higher values allow brighter mid-highlights to lift.
* **Hard Peak Ceiling (Nits)** (`1000`): Soft-clamps lifted pixels so they never exceed your display's peak nit ceiling (while leaving pixels already above the ceiling untouched).

### 5. Cinematic Letterbox Exclusions
Automatically detects top and bottom cinematic black bars so cutscenes aren't over-brightened.
* **Letterbox: Disable Driving Detection** (`On`): Forces driving vignette detection to `0%` during letterboxed cutscenes.
* **Letterbox: Disable Evening/Night Detection** (`On`): Freezes the current Day/Night state during cutscenes so dark letterbox bars don't trigger a night shift.
* **Letterbox: Disable All Vignette Effects** (`On`): Smoothly disables both Base and Driving vignette lifts during letterboxed cutscenes.
* **Letterbox Bar Max Threshold (Nits)** (`0.050`): Maximum luminance (in nits) allowed in the top and bottom outer strips to qualify as cinematic black bars.
* **Letterbox Hold / Anti-Flicker (Sec)** (`0.60`): Hold timer that bridges brief dark camera cuts inside a cinematic so the effect doesn't pulse on and off.

### 6. Auto-Detection & Debug
Tunes sensitivity, transition speeds, and on-screen diagnostic meters.
* **Bottom Vignette Gradient Trigger Ratio** (`2.35`): How much darker the bottom edge must be relative to the lower-mid ground to trigger Evening/Night mode (allows detection in late evening/early morning while the sky is still bright).
* **Bottom Gradient Sensitivity Range** (`1.10`): Controls how gradually Evening/Night mode ramps from `0%` to `100%` once above the trigger ratio.
• Dark-Night Sky Backup Threshold (Nits) (8.0): Upper-screen median nit threshold that keeps Evening/Night mode locked at 100% during full night even when looking up at the sky.
• Evening/Night Transition Inertia (Sec) (12): Slow fade duration for Day/Night shifts so brief visits to dark daytime interiors or tunnels don't trigger false night shifts.
• Driving Trigger Ratio (2.00): Minimum brightness ratio between the inner mid-ring and outer corners required to trigger Driving mode.
• Driving Sensitivity Range (1.00): Ramp width from 0% to 100% driving detection once above Driving Trigger Ratio.
• Driving Fade Speed (0.1): Temporal smoothing speed for driving transitions (lower = smoother, slower fade; higher = faster snap).
• Driving Override (-1 = Auto, 0..1 = Force) (-1.00): Set to 0.0 to preview pure On-Foot settings or 1.0 while parked to dial in Driving settings; return to -1.0 for automatic detection.
• Show Mask & Detection Bars (Off): Displays a green radial mask preview tint and three real-time status meters in the top-left corner:
	• Top Bar (Green): Driving Detection (0% – 100%)
	• Middle Bar (Blue): Evening/Night Mode (0% = Day, 100% = Evening/Night)
	• Bottom Bar (Amber): Cinematic Letterbox Active (0% – 100%)



⚠️ Veyra v2.2.6+ Compatibility Note (Freeze / Reconnect Fix)

Veyra v2.2.6 enables Performance Optimized by default, which can cause Veyra to freeze and repeatedly reset its connection (DXGI_ERROR_DEVICE_HUNG) when ReShade is installed and VFG Quality is set to High.
How to Fix It (Pick One):

• Option A — Lower Latency (Recommended): Keep Performance Optimized ON, and change VFG Quality from High to High + Medium (e.g., at 1080p VFG render resolution). This eliminates the freeze and cuts ~4 ms of latency compared to the non-optimized path.

• Option B — Pure High VFG Quality: Toggle Performance Optimized OFF in Veyra's settings to use the standard CUDA VFG backend, which works with pure High VFG quality without hanging.
Why This Happens (Technical Details):

• Turning Performance Optimized on switches Veyra's frame generation from the isolated CUDA VFG backend to the DirectML + HLSL cached engine, which executes directly inside Veyra's D3D12 graphics/compute queue.

• On some setups (including RTX 50-series GPUs), pairing ReShade's D3D12 swapchain wrapper with the heavy pure High DirectML VFG kernel stalls the D3D12 command queue long enough to trip Windows' GPU driver TDR timeout (DXGI_ERROR_DEVICE_HUNG), forcing Veyra to reset its device and reconnect.

• Using High + Medium (mixed VFG) lightens per-frame DirectML queue submissions enough to stay clear of the TDR timeout while keeping the DirectML latency benefits, whereas disabling Performance Optimized falls back to the CUDA VFG path where ReShade's D3D12 hook doesn't interfere.

• Bonus Tip: Keep only the shader packages you actually use (AdaptiveInverseVignette-v9.fx, ReShade_HDR_shaders, and qUINT, plus ReShade.fxh / ReShadeUI.fxh) inside your reshade-shaders\Shaders folder so ReShade compiles in under a second whenever Veyra reconnects.
