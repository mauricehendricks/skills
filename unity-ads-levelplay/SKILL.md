---
name: unity-ads-levelplay
description: Integrate Unity Ads as a bidding network through Unity LevelPlay in Unity games. Use for iOS and Android dashboard mapping, interstitial lifecycle, Editor mock input, device QA, test routing, ad removal and ad-free release verification.
---

# Unity Ads via LevelPlay

Start with the user's requested platforms, formats, release scope and test device. Inspect the Unity version, package manifest and lock, active profile, existing initialization, native dependency files and UI input backend. Keep working integrations intact. For a dashboard-only question, answer the current step without changing code.

## Map the two dashboards

LevelPlay mediates requests. Unity Ads supplies ads. Use the LevelPlay identifiers in the game and the Unity Ads identifiers in the bidder configuration.

1. Confirm the intended organization, project and platform-specific bundle identifier. For an unpublished app use the dashboard's unpublished flow. Ask the publisher to resolve audience classification and consent choices if unclear. Do not infer child-directed status from a family-friendly rating.
2. In LevelPlay add the app for each platform. Create the requested ad unit. Record its **LevelPlay App Key** and **Ad Unit ID** for the game. Never place reporting credentials in client code, assets, screenshots or logs.
3. In Unity Monetization select the matching project and mediation partner. For manual setup create or locate the platform's bidding placement under the matching format. Copy the **Game ID** for that platform and the **Placement ID** shown under the placement name. The project UUID is a different identifier.
4. In LevelPlay Networks connect Unity Ads using the credentials requested there, typically the statistics API key and organization core ID. Let the owner enter secrets directly. Use bidder auto-setup for new mappings or manual setup for existing placements. Avoid duplicate bidders. Check the current [Unity Ads integration guide](https://docs.unity.com/en-us/grow/levelplay/sdk/unity/networks/guides/unity-ads) before provisioning service accounts.
5. Under Instances → Unity Ads choose bidding, enter the Game ID and map the format to the exact Placement ID. Choose a descriptive instance name independently. Select the intended mediation group and save. Check the bidder appears in Mediation for the correct app, ad unit and countries. A listed bidder does not prove device delivery.

## Implement the integration

- Install the supported LevelPlay package and compatible Unity Ads adapter through Network Manager. Check resolver dependencies and generated Gradle or iOS package configuration. Avoid duplicate standalone Ads initialization. Verify API signatures against the installed version.
- Give one owner responsibility for initialization, callbacks and shutdown. If using a persistent prefab, prevent duplicate instances and release scene references. Check package auto-initialization settings before relying on a consent or QA gate.
- Decide eligibility before loading. Respect verified ad removal, pending ownership and applicable privacy choices. Keep simulated ownership separate from real billing. Verify restore behavior before offering real purchases.
- After initialization succeeds create the interstitial with the LevelPlay ad unit ID. Subscribe before loading. Preload, check readiness and caps, then show only at the agreed natural break. Count each completed session once. Persist cadence only if intended. Avoid counting menu navigation or retries twice.
- Store one continuation. Clear it before invoking on close or display failure. Continue immediately on missing inventory or exceptions. Prevent overlapping displays and tight retry loops. Unsubscribe before disposal. Keep rewarded formats separate and implement only on request.

## Separate previews, network QA and production

Use build-scoped symbols. Default to offline previews for gameplay work. Editor mocks can depend on the selected mobile target. Verify mouse and simulated touch, focus, screen scaling, paused time, scene reload and two consecutive dismissals. If Close fails, inspect the installed mock's input handling and check for competing UI. Keep any mock workaround Editor-only. Never intercept native ad controls.

For hardware QA use a development build with explicit opt-in before SDK initialization or preloading. Check [integration testing](https://docs.unity.com/en-us/grow/levelplay/platform/get-started/integration-testing) for current routing rules.

1. Verify the native adapter and signing on a physical device. Use a fresh export per configuration. For iOS use a Mac and Xcode. If the workflow needs IDFA, configure the purpose string and request tracking permission appropriately. Keep a local fallback when denied or restricted.
2. Use the [Integration Helper](https://docs.unity.com/en-us/grow/levelplay/sdk/unity/integration-helper) or device logs privately to obtain the advertising ID. Reject missing or all-zero values for ID-based testing.
3. In LevelPlay Test devices select the platform app, register the device and advertising ID, choose Unity Ads and the ad unit, activate **Test ads** and verify the routing before confirming in-app. Routing resets within 24 hours. Recheck before resuming. A QA label, ATT authorization or local checkbox cannot guarantee test inventory. If uncertain stay offline. Do not interact with suspected live ads.
4. Test load, display, dismissal, repeat display, loss of connectivity and return to gameplay. Distinguish the SDK integration test suite from end-to-end gameplay.

For an ad-free release exclude requests, simulated purchases, counters, settings controls, prompts and diagnostics. If the SDK can remain bundled, keep dependencies stable across profiles. Disable automatic initialization and automatic diagnostics. Verify the release makes no ad requests and inspect native permissions and privacy manifests. If the user requires an SDK-free binary, check shared resolver consumers and verify the final archive separately. Test switching back to development. Report which checks passed in Editor, player compilation, exported artifacts and on hardware, with outstanding blockers.
