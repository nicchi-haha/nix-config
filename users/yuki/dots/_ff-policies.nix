{
  NewTabPage = false;
  Homepage = {
    StartPage = "none";
  };

  DisableAccounts = true;
  DisableFirefoxStudies = true;
  DisableTelemetry = true;
  DontCheckDefaultBrowser = true;
  AutofillAddressEnabled = false;
  AutofillCreditCardEnabled = false;
  PasswordManagerEnabled = false;
  NoDefaultBookmarks = true;

  AIControls = {
    Default = {
      Value = "blocked";
    };

    Translations = {
      Value = "available";
    };
  };

  DNSOverHTTPS = {
    Enable = true;
    Fallback = false;
  };

  HttpsOnlyMode = "enabled";

  ClearOnShutdown = {
    BrowsingHistoryAndDownloads = true;
    CookiesAndStorage = true;
    Cache = true;
    FormData = true;
  };

  EnableTrackingProtection = {
    Value = true;
    Category = "strict";
    BaselineExceptions = false;
    ConvenienceExceptions = false;
  };

  Preferences = import ./_ff-prefs.nix; 
}
