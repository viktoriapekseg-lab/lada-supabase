
# Ládanyilvántartó – Supabase (közös adatbázis)

## Lépések
1) Supabase projekt → jegyezd fel Project URL + anon key
2) Supabase → SQL → futtasd a `schema.sql`-t
3) Vercel → Settings → Environment Variables
   - `VITE_SUPABASE_URL` = Project URL
   - `VITE_SUPABASE_ANON_KEY` = anon public key
   (Production + Preview + Development pipálva)
4) Deploy (Upload ZIP) → Vite build (`npm run build`) → Output `dist`
5) Domain hozzákötés, hard refresh

Ha nincs beállítva az env, az app „Beállítás szükséges” képernyőt mutat.
