// Supabase bağlantısı — ziyaret istatistikleri için.
// Boş bırakılırsa site çalışır ama istatistik toplanmaz.
// Değerler: Supabase → Project Settings → API (Data API) → Project URL ve
// "publishable" (ya da eski "anon public") anahtar. Bu anahtar herkese açık
// olacak şekilde tasarlandı; verileri veri tabanındaki RLS kuralları korur.
window.CICEK_CONFIG = {
  supabaseUrl: "",
  supabaseAnonKey: "",
};
