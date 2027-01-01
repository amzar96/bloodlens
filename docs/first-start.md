# Open Bloodlens for the first time

Bloodlens has no Apple Developer signature, so macOS blocks its first start.
You must allow the app one time.

Do this only if you got Bloodlens from [its releases page](https://github.com/laksamanakeris/bloodlens/releases) or with `brew install --cask laksamanakeris/tap/bloodlens`.

## Steps

1. Open **Bloodlens** from the Applications folder. macOS shows this warning:

   <img src="first-start-warning.png" width="260" alt="The macOS warning: Bloodlens Not Opened. Its buttons are Done and Move to Bin.">

2. Click **Done**. Do not click **Move to Bin** (or **Move to Trash**), because that deletes the app.
3. Open the Apple menu, then **System Settings**.
4. Click **Privacy & Security** in the sidebar.
5. Scroll down to **Security**.
6. Find the message about Bloodlens, and click **Open Anyway**.

   <img src="first-start-open-anyway.png" width="464" alt="The Security section, with the message that Bloodlens was blocked and the Open Anyway button.">

7. If macOS shows the warning again, click **Open** or **Open Anyway**.
8. If macOS asks for your login password, enter it.

Bloodlens opens. After this, open it as you open other apps.
macOS may block the app again after an update. If it does, do the same steps.

## If you do not see Open Anyway

| Cause | What to do |
|---|---|
| The warning is still open | Click **Done**, then look again |
| You did not try to open the app first | Do step 1 again |
| You opened the app more than about one hour ago | Do step 1 again. Apple shows the button for about one hour |
| Your organization manages the Mac | Ask your administrator. The organization may block this button |

## Check the download

This step is optional. It applies to the zip file.

```sh
shasum -a 256 ~/Downloads/Bloodlens-macos-arm64.zip
```

Compare the result with the SHA-256 on the releases page. If they are different, do not open the app.
Homebrew does this check for you.

## What Apple says

Apple did not check this app. Apple tells you not to open such an app unless you trust its source.
Read [Apple's page on safe app opening](https://support.apple.com/en-us/102445) and [Apple's steps](https://support.apple.com/guide/mac-help/open-a-mac-app-from-an-unknown-developer-mh40616/mac).
To build the app from the source instead, read [Development](../README.md#development).
