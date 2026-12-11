# @capgo/capacitor-compass

Get the device compass heading in degrees on iOS and Android, as a one-off reading or a live stream. Point users toward a place, rotate a map or build a qibla finder.

<a href="https://capgo.app/?ref=plugin_compass"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-compass" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_compass">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_compass) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-compass` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-compass to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_compass) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_compass)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-compass/main/assets/github-social-preview.png" alt="@capgo/capacitor-compass for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Current heading**: `getCurrentHeading()` returns the heading in degrees.
- **Live updates**: `startListening()` emits `headingChange` events, `stopListening()` stops them.
- **Accuracy**: `watchAccuracy()`, `getAccuracy()` and the `accuracyChange` event so you can ask users to calibrate.
- **Permissions**: `checkPermissions()` and `requestPermissions()`.
- **Platforms**: iOS and Android. iOS uses Core Location heading, Android uses the device sensors. Not available on web.

## Why Capacitor Compass?

The official Capacitor [Motion API](https://capacitorjs.com/docs/apis/motion) relies on web APIs for compass/heading data, which provides a suboptimal developer experience:

- **Inconsistent behavior** across platforms
- **Additional permissions handling** through web APIs
- **Limited accuracy** compared to native implementations
- **Poor performance** on some devices
- **No accuracy monitoring** to ensure reliable compass readings

This plugin provides **true native compass functionality** using:

- **iOS**: `CLLocationManager` for accurate heading data via CoreLocation
- **Android**: Hardware sensors (accelerometer + magnetometer) for precise bearing calculation
- **Accuracy monitoring**: Monitor compass accuracy on Android and prompt users to calibrate when needed
- **Event-based API**: Modern `addListener` pattern for real-time heading updates

Essential for navigation apps, augmented reality, location-based games, and any app needing accurate compass heading.

## Compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

## Migrating from v8 to v9

v9 of `@capgo/capacitor-compass` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-compass@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

## Install

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-compass` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-compass
npx cap sync
```

## Requirements

### iOS

Add the following to your `Info.plist`:

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>We need access to your location to determine compass heading</string>
```

### Android

No additional setup required. The plugin uses the device's accelerometer and magnetometer sensors.

## Usage

```typescript
import { CapgoCompass, CompassAccuracy } from '@capgo/capacitor-compass';

// Get current heading once
const { value } = await CapgoCompass.getCurrentHeading();
console.log('Current heading:', value, 'degrees');

// Listen for continuous heading updates
const handle = await CapgoCompass.addListener('headingChange', (event) => {
  console.log('Heading:', event.value, 'degrees');
});

// Start the compass sensor
await CapgoCompass.startListening();

// Monitor compass accuracy (Android only)
const accuracyHandle = await CapgoCompass.addListener('accuracyChange', (event) => {
  console.log('Compass accuracy:', event.accuracy);
  if (event.accuracy < CompassAccuracy.MEDIUM) {
    console.log('Compass needs calibration');
    // Show your own custom UI to prompt user to calibrate
  }
});

// Start accuracy monitoring
await CapgoCompass.watchAccuracy();

// Get current accuracy
const { accuracy } = await CapgoCompass.getAccuracy();
console.log('Current accuracy:', accuracy);

// Later: stop listening
await CapgoCompass.stopListening();
await CapgoCompass.unwatchAccuracy();
await handle.remove();
await accuracyHandle.remove();
```

<!-- capgo-related-plugins:start -->
## Related Capgo Plugins

### Related & complementary Capgo plugins

- [`@capgo/capacitor-accelerometer`](https://github.com/Cap-go/capacitor-accelerometer) ([docs](https://capgo.app/docs/plugins/accelerometer/)) — Magnetic and true compass heading plus calibration accuracy monitoring. Orientation sensor sibling to `capacitor-accelerometer`.

<!-- capgo-related-plugins:end -->

## API

<docgen-index>

* [`getCurrentHeading()`](#getcurrentheading)
* [`getPluginVersion()`](#getpluginversion)
* [`startListening(...)`](#startlistening)
* [`stopListening()`](#stoplistening)
* [`addListener('headingChange', ...)`](#addlistenerheadingchange-)
* [`addListener('accuracyChange', ...)`](#addlisteneraccuracychange-)
* [`removeAllListeners()`](#removealllisteners)
* [`checkPermissions()`](#checkpermissions)
* [`requestPermissions()`](#requestpermissions)
* [`watchAccuracy()`](#watchaccuracy)
* [`unwatchAccuracy()`](#unwatchaccuracy)
* [`getAccuracy()`](#getaccuracy)
* [Interfaces](#interfaces)
* [Type Aliases](#type-aliases)
* [Enums](#enums)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Capacitor Compass Plugin interface for reading device compass heading.

### getCurrentHeading()

```typescript
getCurrentHeading() => Promise<CompassHeading>
```

Get the current compass heading in degrees.
On iOS, the heading is updated in the background, and the latest value is returned.
On Android, the heading is calculated when the method is called using accelerometer and magnetometer sensors.
Not implemented on Web.

**Returns:** <code>Promise&lt;<a href="#compassheading">CompassHeading</a>&gt;</code>

**Since:** 7.0.0

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version.

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

**Since:** 7.0.0

--------------------


### startListening(...)

```typescript
startListening(options?: ListeningOptions | undefined) => Promise<void>
```

Start listening for compass heading changes via events.
This starts the compass sensors and emits 'headingChange' events.

| Param         | Type                                                          | Description                                      |
| ------------- | ------------------------------------------------------------- | ------------------------------------------------ |
| **`options`** | <code><a href="#listeningoptions">ListeningOptions</a></code> | - Optional configuration for throttling behavior |

**Since:** 7.0.0

--------------------


### stopListening()

```typescript
stopListening() => Promise<void>
```

Stop listening for compass heading changes.
This stops the compass sensors and stops emitting events.

**Since:** 7.0.0

--------------------


### addListener('headingChange', ...)

```typescript
addListener(eventName: 'headingChange', listenerFunc: (event: HeadingChangeEvent) => void) => Promise<{ remove: () => Promise<void>; }>
```

Add a listener for compass heading change events.

| Param              | Type                                                                                  | Description                                      |
| ------------------ | ------------------------------------------------------------------------------------- | ------------------------------------------------ |
| **`eventName`**    | <code>'headingChange'</code>                                                          | - The event to listen for ('headingChange')      |
| **`listenerFunc`** | <code>(event: <a href="#headingchangeevent">HeadingChangeEvent</a>) =&gt; void</code> | - The function to call when the event is emitted |

**Returns:** <code>Promise&lt;{ remove: () =&gt; Promise&lt;void&gt;; }&gt;</code>

**Since:** 7.0.0

--------------------


### addListener('accuracyChange', ...)

```typescript
addListener(eventName: 'accuracyChange', listenerFunc: (event: AccuracyChangeEvent) => void) => Promise<{ remove: () => Promise<void>; }>
```

Add a listener for compass accuracy change events.
Only supported on Android. On iOS and Web, this will never emit events.

| Param              | Type                                                                                    | Description                                      |
| ------------------ | --------------------------------------------------------------------------------------- | ------------------------------------------------ |
| **`eventName`**    | <code>'accuracyChange'</code>                                                           | - The event to listen for ('accuracyChange')     |
| **`listenerFunc`** | <code>(event: <a href="#accuracychangeevent">AccuracyChangeEvent</a>) =&gt; void</code> | - The function to call when the event is emitted |

**Returns:** <code>Promise&lt;{ remove: () =&gt; Promise&lt;void&gt;; }&gt;</code>

**Since:** 8.2.0

--------------------


### removeAllListeners()

```typescript
removeAllListeners() => Promise<void>
```

Remove all listeners for this plugin.

**Since:** 7.0.0

--------------------


### checkPermissions()

```typescript
checkPermissions() => Promise<PermissionStatus>
```

Check the current permission status for accessing compass data.
On iOS, this checks location permission status.
On Android, this always returns 'granted' as no permissions are required.

**Returns:** <code>Promise&lt;<a href="#permissionstatus">PermissionStatus</a>&gt;</code>

**Since:** 7.0.0

--------------------


### requestPermissions()

```typescript
requestPermissions() => Promise<PermissionStatus>
```

Request permission to access compass data.
On iOS, this requests location permission (required for heading data).
On Android, this resolves immediately as no permissions are required.

**Returns:** <code>Promise&lt;<a href="#permissionstatus">PermissionStatus</a>&gt;</code>

**Since:** 7.0.0

--------------------


### watchAccuracy()

```typescript
watchAccuracy() => Promise<void>
```

Start monitoring compass accuracy.
On Android, this monitors the magnetometer accuracy and emits accuracyChange events.
Developers can listen to these events and implement their own UI for calibration prompts.
On iOS and Web, this method does nothing as compass accuracy monitoring is not available.

**Since:** 8.2.0

--------------------


### unwatchAccuracy()

```typescript
unwatchAccuracy() => Promise<void>
```

Stop monitoring compass accuracy.
This stops the accuracy monitoring.

**Since:** 8.2.0

--------------------


### getAccuracy()

```typescript
getAccuracy() => Promise<{ accuracy: CompassAccuracy; }>
```

Get the current compass accuracy level.
On Android, returns the current magnetometer sensor accuracy.
On iOS and Web, always returns <a href="#compassaccuracy">CompassAccuracy.UNKNOWN</a> as accuracy monitoring is not available.

**Returns:** <code>Promise&lt;{ accuracy: <a href="#compassaccuracy">CompassAccuracy</a>; }&gt;</code>

**Since:** 8.2.0

--------------------


### Interfaces


#### CompassHeading

Result containing the compass heading value.

| Prop        | Type                | Description                        |
| ----------- | ------------------- | ---------------------------------- |
| **`value`** | <code>number</code> | Compass heading in degrees (0-360) |


#### ListeningOptions

Options for configuring compass listening behavior.

| Prop                   | Type                | Description                                                                                                                                                       | Default          | Since |
| ---------------------- | ------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------- | ----- |
| **`minInterval`**      | <code>number</code> | Minimum interval between heading change events in milliseconds. Lower values = more frequent updates but higher CPU/battery usage.                                | <code>100</code> | 8.1.4 |
| **`minHeadingChange`** | <code>number</code> | Minimum heading change in degrees required to trigger an event. Lower values = more sensitive but more events. Handles wraparound (e.g., 359° to 1° = 2° change). | <code>2.0</code> | 8.1.4 |


#### HeadingChangeEvent

Event data for heading change events.

| Prop        | Type                | Description                        |
| ----------- | ------------------- | ---------------------------------- |
| **`value`** | <code>number</code> | Compass heading in degrees (0-360) |


#### AccuracyChangeEvent

Event data for accuracy change events.

| Prop           | Type                                                        | Description                           |
| -------------- | ----------------------------------------------------------- | ------------------------------------- |
| **`accuracy`** | <code><a href="#compassaccuracy">CompassAccuracy</a></code> | Current accuracy level of the compass |


#### PermissionStatus

Permission status for compass plugin.

| Prop          | Type                                                        | Description                                                                                                                                                                             | Since |
| ------------- | ----------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----- |
| **`compass`** | <code><a href="#permissionstate">PermissionState</a></code> | Permission state for accessing compass/location data. On iOS, this requires location permission to access heading. On Android, no special permissions are required for compass sensors. | 7.0.0 |


### Type Aliases


#### PermissionState

<code>'prompt' | 'prompt-with-rationale' | 'granted' | 'denied'</code>


### Enums


#### CompassAccuracy

| Members          | Value           | Description                                                         |
| ---------------- | --------------- | ------------------------------------------------------------------- |
| **`HIGH`**       | <code>3</code>  | High accuracy - approximates to less than 5 degrees of error        |
| **`MEDIUM`**     | <code>2</code>  | Medium accuracy - approximates to less than 10 degrees of error     |
| **`LOW`**        | <code>1</code>  | Low accuracy - approximates to less than 15 degrees of error        |
| **`UNRELIABLE`** | <code>0</code>  | Unreliable accuracy - approximates to more than 15 degrees of error |
| **`UNKNOWN`**    | <code>-1</code> | Unknown accuracy value                                              |

</docgen-api>

## Credits

This plugin is inspired by [capacitor-native-compass](https://github.com/HeyItsBATMAN/capacitor-native-compass) by HeyItsBATMAN.
