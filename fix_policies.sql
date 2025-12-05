-- Fix RLS Policies untuk profiles table

-- 1. Drop existing policies
DROP POLICY IF EXISTS "Users can view own profile" ON profiles;
DROP POLICY IF EXISTS "Users can update own profile" ON profiles;
DROP POLICY IF EXISTS "Users can insert own profile" ON profiles;
DROP POLICY IF EXISTS "Enable all for authenticated users on profiles" ON profiles;

-- 2. Create simple policy for all operations
CREATE POLICY "Enable all for authenticated users on profiles" ON profiles
    FOR ALL USING (auth.role() = 'authenticated');

-- 3. Test insert manual
INSERT INTO profiles (id, email, full_name, jurusan) 
VALUES ('test-123', 'test@example.com', 'Test User', 'Informatika');