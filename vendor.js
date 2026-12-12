// Use LANG environment variable to choose locale
pref("intl.locale.requested", "");

// Disable default mailer checking
pref("mail.shell.checkDefaultMail", false);

// Don't disable our bundled extensions in the application directory
pref("extensions.autoDisableScopes", 11);
pref("extensions.shownSelectionUI", true);

// The AppImage ships its own updater, not the bundled one
pref("app.update.auto", false);
pref("app.update.background.enabled", false);
