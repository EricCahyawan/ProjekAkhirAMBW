-- Debug script untuk testing profiles table

-- 1. Cek apakah tabel profiles ada
SELECT * FROM profiles;

-- 2. Temporarily disable RLS untuk testing
ALTER TABLE profiles DISABLE ROW LEVEL SECURITY;

-- 3. Test insert manual
INSERT INTO profiles (id, email, full_name, jurusan) 
VALUES ('test-123', 'test@example.com', 'Test User', 'Informatika');

-- 4. Cek hasil insert
SELECT * FROM profiles;

-- 5. Enable RLS kembali
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;

-- 6. Drop dan recreate policies yang lebih permisif
DROP POLICY IF EXISTS "Users can view own profile" ON profiles;
DROP POLICY IF EXISTS "Users can update own profile" ON profiles;
DROP POLICY IF EXISTS "Users can insert own profile" ON profiles;

-- 7. Buat policy baru yang lebih sederhana
CREATE POLICY "Enable all for authenticated users" ON profiles
    FOR ALL USING (auth.role() = 'authenticated');