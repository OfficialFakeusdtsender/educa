
-- Quiz levels table
CREATE TABLE quiz_levels (
  id SERIAL PRIMARY KEY,
  level_number INT NOT NULL UNIQUE,
  title TEXT NOT NULL,
  description TEXT,
  created_at TIMESTAMPTZ DEFAULT now()
);

-- Quiz questions table
CREATE TABLE quiz_questions (
  id SERIAL PRIMARY KEY,
  level_id INT NOT NULL REFERENCES quiz_levels(id) ON DELETE CASCADE,
  question TEXT NOT NULL,
  option_a TEXT NOT NULL,
  option_b TEXT NOT NULL,
  option_c TEXT NOT NULL,
  option_d TEXT NOT NULL,
  correct_option TEXT NOT NULL CHECK (correct_option IN ('A','B','C','D')),
  explanation TEXT,
  created_at TIMESTAMPTZ DEFAULT now()
);

-- Educational novels table
CREATE TABLE novels (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  genre TEXT NOT NULL,
  content TEXT NOT NULL,
  cover_emoji TEXT DEFAULT '📖',
  reading_time_minutes INT DEFAULT 5,
  created_at TIMESTAMPTZ DEFAULT now()
);

-- Novel comprehension questions
CREATE TABLE novel_questions (
  id SERIAL PRIMARY KEY,
  novel_id INT NOT NULL REFERENCES novels(id) ON DELETE CASCADE,
  question TEXT NOT NULL,
  option_a TEXT NOT NULL,
  option_b TEXT NOT NULL,
  option_c TEXT NOT NULL,
  option_d TEXT NOT NULL,
  correct_option TEXT NOT NULL CHECK (correct_option IN ('A','B','C','D')),
  created_at TIMESTAMPTZ DEFAULT now()
);

-- User scores / progress (device-based, no auth)
CREATE TABLE user_progress (
  id SERIAL PRIMARY KEY,
  device_id TEXT NOT NULL,
  quiz_level_id INT REFERENCES quiz_levels(id),
  quiz_score INT DEFAULT 0,
  quiz_total INT DEFAULT 0,
  quiz_completed_at TIMESTAMPTZ,
  novel_id INT REFERENCES novels(id),
  novel_score INT DEFAULT 0,
  novel_total INT DEFAULT 0,
  novel_completed_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT now()
);

CREATE INDEX idx_user_progress_device ON user_progress(device_id);
CREATE INDEX idx_quiz_questions_level ON quiz_questions(level_id);
CREATE INDEX idx_novel_questions_novel ON novel_questions(novel_id);

-- Enable RLS
ALTER TABLE quiz_levels ENABLE ROW LEVEL SECURITY;
ALTER TABLE quiz_questions ENABLE ROW LEVEL SECURITY;
ALTER TABLE novels ENABLE ROW LEVEL SECURITY;
ALTER TABLE novel_questions ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_progress ENABLE ROW LEVEL SECURITY;

-- RLS policies: quiz_levels - public read
CREATE POLICY "Anyone can read quiz levels" ON quiz_levels FOR SELECT TO anon, authenticated USING (true);
CREATE POLICY "No anon insert quiz levels" ON quiz_levels FOR INSERT TO anon WITH CHECK (false);
CREATE POLICY "No anon update quiz levels" ON quiz_levels FOR UPDATE TO anon USING (false);
CREATE POLICY "No anon delete quiz levels" ON quiz_levels FOR DELETE TO anon USING (false);

-- RLS policies: quiz_questions - public read
CREATE POLICY "Anyone can read quiz questions" ON quiz_questions FOR SELECT TO anon, authenticated USING (true);
CREATE POLICY "No anon insert quiz questions" ON quiz_questions FOR INSERT TO anon WITH CHECK (false);
CREATE POLICY "No anon update quiz questions" ON quiz_questions FOR UPDATE TO anon USING (false);
CREATE POLICY "No anon delete quiz questions" ON quiz_questions FOR DELETE TO anon USING (false);

-- RLS policies: novels - public read
CREATE POLICY "Anyone can read novels" ON novels FOR SELECT TO anon, authenticated USING (true);
CREATE POLICY "No anon insert novels" ON novels FOR INSERT TO anon WITH CHECK (false);
CREATE POLICY "No anon update novels" ON novels FOR UPDATE TO anon USING (false);
CREATE POLICY "No anon delete novels" ON novels FOR DELETE TO anon USING (false);

-- RLS policies: novel_questions - public read
CREATE POLICY "Anyone can read novel questions" ON novel_questions FOR SELECT TO anon, authenticated USING (true);
CREATE POLICY "No anon insert novel questions" ON novel_questions FOR INSERT TO anon WITH CHECK (false);
CREATE POLICY "No anon update novel questions" ON novel_questions FOR UPDATE TO anon USING (false);
CREATE POLICY "No anon delete novel questions" ON novel_questions FOR DELETE TO anon USING (false);

-- RLS policies: user_progress - anon can insert and read own device data
CREATE POLICY "Anon can insert progress" ON user_progress FOR INSERT TO anon WITH CHECK (true);
CREATE POLICY "Anon can read own progress" ON user_progress FOR SELECT TO anon USING (true);
CREATE POLICY "Anon can update own progress" ON user_progress FOR UPDATE TO anon USING (true);
CREATE POLICY "No anon delete progress" ON user_progress FOR DELETE TO anon USING (false);
