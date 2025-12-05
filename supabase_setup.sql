-- Supabase Database Setup untuk Student Productivity App
-- Fokus pada 3 fitur utama: Autentikasi, Jadwal Kuliah, Manajemen Tugas

-- 1. Tabel Profiles (User Profile)
CREATE TABLE profiles (
    id UUID REFERENCES auth.users(id) PRIMARY KEY,
    email TEXT NOT NULL,
    full_name TEXT NOT NULL,
    jurusan TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 2. Tabel Tasks (Manajemen Tugas)
CREATE TABLE tasks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    judul TEXT NOT NULL,
    deskripsi TEXT,
    deadline TIMESTAMP WITH TIME ZONE NOT NULL,
    prioritas TEXT CHECK (prioritas IN ('low', 'medium', 'high')) DEFAULT 'medium',
    status TEXT CHECK (status IN ('pending', 'inProgress', 'done')) DEFAULT 'pending',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3. Tabel Schedules (Jadwal Kuliah)
CREATE TABLE schedules (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    nama_matkul TEXT NOT NULL,
    hari TEXT CHECK (hari IN ('senin', 'selasa', 'rabu', 'kamis', 'jumat', 'sabtu', 'minggu')) NOT NULL,
    jam_mulai TEXT NOT NULL,
    jam_selesai TEXT NOT NULL,
    lokasi TEXT,
    dosen TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Row Level Security (RLS) Policies

-- Enable RLS
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE tasks ENABLE ROW LEVEL SECURITY;
ALTER TABLE schedules ENABLE ROW LEVEL SECURITY;

-- Profiles policies (simplified)
CREATE POLICY "Enable all for authenticated users on profiles" ON profiles
    FOR ALL USING (auth.role() = 'authenticated');

-- Tasks policies
CREATE POLICY "Enable all for authenticated users on tasks" ON tasks
    FOR ALL USING (auth.role() = 'authenticated');

-- Schedules policies
CREATE POLICY "Enable all for authenticated users on schedules" ON schedules
    FOR ALL USING (auth.role() = 'authenticated');



-- Indexes untuk performa
CREATE INDEX idx_tasks_user_id ON tasks(user_id);
CREATE INDEX idx_tasks_deadline ON tasks(deadline);
CREATE INDEX idx_schedules_user_id ON schedules(user_id);
CREATE INDEX idx_schedules_hari ON schedules(hari);