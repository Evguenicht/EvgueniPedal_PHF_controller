EVGUENIPEDAL PHF — USER GUIDE
================================

OVERVIEW
--------
EvgueniPedal PHF reads supported racing-game telemetry and sends haptic
commands to the MOZA Active Pedal. The launcher configures the game profile,
vehicle sub-profile, telemetry input and haptic alerts. The PHF controller
runs separately and loads the saved configuration at startup.

FOLDER LAYOUT
-------------
- Lanceur_EvgueniPedal.pyw: graphical configuration launcher (English UI).
- EPPHF_settings.json: application settings created/updated by the launcher.
- modules/: controller, PHF protocol and game telemetry readers.
- requirement/: dependency installation helper and requirements list.
- README_EN.txt / README_FR.txt: documentation.

INSTALLATION
------------
1. Extract the complete ZIP while preserving the folder structure.
2. Install 64-bit Python (Python 3.11 recommended).
3. Install dependencies from the application root:
      py -m pip install -r requirements.txt
4. Double-click Lanceur_EvgueniPedal.pyw, or run:
      pyw Lanceur_EvgueniPedal.pyw
5. Select the game and configure its settings.
6. Click “Save settings”, then click “Launch PHF controller”.

Do not move individual files out of modules/. The launcher adds modules/ to
Python's module search path and starts modules/PHF_controller.py. The
controller reads EPPHF_settings.json from the application root.

BASIC WORKFLOW
--------------
1. Select the game in the General tab.
2. Select the vehicle sub-profile, or keep “Default profile”.
3. Configure the PHF serial port and telemetry options.
4. Configure understeer and brake alerts in the Throttle and Brake tabs.
5. Click “Save settings”.
6. Launch or restart the PHF controller so it reloads the saved settings.

UNDERSTEER DETECTION
--------------------
The Throttle tab contains the understeer-related settings. There are two
distinct approaches; their availability depends on the telemetry supplied
by the selected game.

A) Front-wheel-slip-based understeer prevention
   For supported games, the application uses measured front-wheel slip from
   telemetry. The alert is intended to warn when the front tyres approach
   the configured slip range. Configure its enable state, minimum/maximum
   slip thresholds, vibration intensity and frequency. The intensity is
   scaled across the configured slip interval and capped at the selected
   maximum intensity.

B) Generic understeer detection
   For games without usable front-wheel-slip telemetry, the optional generic
   detector uses steering angle relative to vehicle speed. Enable it with
   “Enable generic detection for games without usable slip telemetry”.
   Its steering/speed parameters and vibration settings are separate from
   the measured-slip alert. This method is an estimate based on steering
   demand and speed; it is not a direct measurement of tyre slip.

For Forza Horizon 6, the measured-slip understeer test uses the absolute front-tyre TireSlipAngle values (lateral slip angle). The longitudinal TireSlipRatio remains available to the brake-lock and rear-slip logic. This FH6 lateral-slip change is intended for user testing; tune the minimum and maximum slip thresholds if the warning is too sensitive or does not activate early enough.\n\nThe two methods are independent. Enable the method appropriate to the game
and telemetry. Avoid enabling both for the same driving condition unless
you deliberately want overlapping warnings. Settings are saved in the
currently selected game profile or vehicle sub-profile.

PREDICTIVE BRAKE WARNING
------------------------
The Brake tab contains the predictive brake warning and wheel-lock features.
The predictive warning uses the configured brake-demand curve and minimum
vehicle speed. The grip coefficient can adjust effective speed using
available wheel-slip information. The tyre-wear coefficient is applied only
when the selected game's telemetry provides usable per-wheel tyre-wear data.
A value of zero disables the corresponding influence.

LMU has class-specific predictive-warning settings. When a recognized LMU
class is available, its settings override the global warning settings.
Unknown classes fall back to the global settings.

Wheel-lock detection and wheel-lock prediction are separate from the
predictive brake warning. Their thresholds, prediction horizon and haptic
alert settings are configured independently where exposed by the UI.

VEHICLE SUB-PROFILES
--------------------
Sub-profiles are manual presets. The application does not identify the car
automatically and does not require game-specific vehicle detection.

To create a vehicle preset:
1. Select the game (for example, Le Mans Ultimate).
2. Select the current profile and tune the settings while driving the car.
3. In the General tab, click “Save as…”.
4. Enter a name, for example “Ferrari 499P”.
5. Confirm. A separate JSON sub-profile is created for that game.

To switch cars:
1. Select the same game.
2. Open the “Vehicle sub-profile” drop-down.
3. Select the saved vehicle name (for example, “Porsche 963”).
4. The saved settings for that vehicle are loaded into the launcher.
5. Save settings and restart the controller if it is already running.

To update a selected sub-profile, edit its settings and click “Save settings”.
To create a separate variant, use “Save as…” and enter a different name.
Use “Manage sub-profiles…” to rename or delete a custom sub-profile.
The built-in default profile is not a custom vehicle preset.

Sub-profiles are separated by game. A preset saved under LMU will not appear
under Assetto Corsa, AMS2 or another game. The selected game keeps its own
default profile and custom vehicle presets. Vehicle names are user-defined;
they do not need to match an internal game identifier.

IMPORTANT
---------
- The controller reads settings at startup. Save changes and restart the
  controller after changing configuration.
- Do not run the launcher hardware test and the controller simultaneously:
  both would try to access the same PHF COM port.
- If haptic feedback is disabled, telemetry may still be read, but vibration
  commands are not sent.
- Keep the complete modules/ folder and the root configuration file together.
- The PHF protocol module contains captured protocol frames. Do not remove it.
- Actual game and MOZA hardware behavior must be validated on the user's PC.

GAME TELEMETRY SETUP
--------------------
Forza Horizon 6:
- Enable Data Out in the game's HUD and Gameplay settings.
- Set the Data Out IP address to 127.0.0.1.
- Set the UDP port to match “FH6 UDP port (Data Out)” in the launcher
  (default: 20444).

F1 26:
- Enable UDP telemetry, select the 2026 packet format and set the IP address
  to 127.0.0.1.
- Set the UDP port to match the launcher's F1 26 UDP port (default: 20777).

Automobilista 2:
- Open Options > System.
- Set Shared Memory to “Project CARS 2”.
- Enter a driving session, select Automobilista 2 in the launcher and start
  the controller.

iRacing:
- Install the listed Python dependencies.
- Start iRacing and enter the car; the controller waits for the SDK.

Other supported readers use their game's documented shared-memory or
telemetry interface. Select the corresponding game profile before starting
the controller.

TROUBLESHOOTING
---------------
- If the controller cannot connect, check the selected game, telemetry
  settings, COM port and whether another program is using the port.
- If the game profile appears not to update, click “Save settings” and
  restart the controller.
- If a vehicle's behavior differs significantly, create a dedicated
  sub-profile instead of changing the default settings for every car.
