// ============================================
// PAPERFLOOR - SUPABASE CONFIGURATION
// ============================================
// Get these values from:
// Supabase Dashboard
// → Project Settings
// → API
//
// IMPORTANT:
// Use the Publishable key only.
// NEVER put the Secret / service-role key here.
// ============================================

const SUPABASE_URL = "https://YOUR-PROJECT-REF.supabase.co";

const SUPABASE_PUBLISHABLE_KEY =
  "YOUR_SUPABASE_PUBLISHABLE_KEY";

window.supabaseClient = null;

if (
  window.supabase &&
  SUPABASE_URL.startsWith("https://") &&
  !SUPABASE_URL.includes("YOUR-PROJECT-REF") &&
  SUPABASE_PUBLISHABLE_KEY &&
  !SUPABASE_PUBLISHABLE_KEY.includes("YOUR_SUPABASE")
) {
  window.supabaseClient =
    window.supabase.createClient(
      SUPABASE_URL,
      SUPABASE_PUBLISHABLE_KEY
    );

  console.log("PaperFloor: Supabase client created");
} else {
  console.warn(
    "PaperFloor: Add your Supabase URL and Publishable Key."
  );
}
