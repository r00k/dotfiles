// Routes links to a Chrome profile. Finicky reloads this file on save.
// Profile values: the name in Chrome's profile menu, or the folder name
// from chrome://version → "Profile Path" (e.g. "Default", "Profile 1").
const WORK = { name: "Google Chrome", profile: "Profile 5" };
const PERSONAL = { name: "Google Chrome", profile: "Profile 1" };
const FRANK = { name: "Google Chrome", profile: "Frank" };

const WORK_APPS = [
  "com.tinyspeck.slackmacgap", // Slack
  "app.tuple.app",
  "app.tuple.rust-rewrite",
  "app.tuple.staging",
  "us.zoom.xos",
  "com.granola.app",
];

const WORK_HOSTS = [
  "tuple.app",
  /.*\.tuple\.app$/,
  "github.com",
  /.*\.github\.com$/,
  "linear.app",
  /.*\.sentry\.io$/,
  "sentry.io",
  "www.notion.so",
  "notion.so",
  "betterstack.com",
  /.*\.betterstack\.com$/,
  "app.chartmogul.com",
  "secure.helpscout.net",
  "savvycal.com",
  "fly.customer.io",
];

export default {
  defaultBrowser: PERSONAL,
  options: { logRequests: false },
  handlers: [
    // Redfetch: bundled app has a bundle ID; `cargo tauri dev` only has a process name.
    {
      match: (url, { opener }) =>
        opener?.bundleId === "com.redfetch.app" || /^redfetch/i.test(opener?.name ?? ""),
      browser: FRANK,
    },
    // Hold a modifier while clicking to override: Option → Work, Shift → Personal.
    { match: () => finicky.getModifierKeys().option, browser: WORK },
    { match: () => finicky.getModifierKeys().shift, browser: PERSONAL },
    { match: finicky.matchHostnames(WORK_HOSTS), browser: WORK },
    { match: (url, { opener }) => WORK_APPS.includes(opener?.bundleId), browser: WORK },
  ],
};
