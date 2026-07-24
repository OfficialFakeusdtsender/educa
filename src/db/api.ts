import { supabase } from '@/client/supabase';
import type { QuizLevel, QuizQuestion, Novel, NovelQuestion, UserProgress } from '@/types/types';

// --- Quiz ---

export async function fetchQuizLevelById(id: number): Promise<QuizLevel | null> {
  const { data, error } = await supabase
    .from('quiz_levels')
    .select('id, level_number, title, description')
    .eq('id', id)
    .maybeSingle();
  if (error) throw new Error(error.message);
  return data;
}

export async function fetchQuizLevelByNumber(levelNumber: number): Promise<QuizLevel | null> {
  if (levelNumber < 1) return null;
  const { data, error } = await supabase
    .from('quiz_levels')
    .select('id, level_number, title, description')
    .eq('level_number', levelNumber)
    .maybeSingle();
  if (error) throw new Error(error.message);
  return data;
}

export async function fetchQuizLevels(page = 0, pageSize = 30): Promise<QuizLevel[]> {
  const from = page * pageSize;
  const to = from + pageSize - 1;
  const { data, error } = await supabase
    .from('quiz_levels')
    .select('id, level_number, title, description')
    .order('level_number', { ascending: true })
    .range(from, to);
  if (error) throw new Error(error.message);
  return Array.isArray(data) ? data : [];
}

export async function fetchQuizQuestions(levelId: number): Promise<QuizQuestion[]> {
  const { data, error } = await supabase
    .from('quiz_questions')
    .select('*')
    .eq('level_id', levelId)
    .order('id', { ascending: true })
    .limit(20);
  if (error) throw new Error(error.message);
  return Array.isArray(data) ? data : [];
}

// --- Novels ---

export async function fetchNovels(page = 0, pageSize = 20): Promise<Novel[]> {
  const from = page * pageSize;
  const to = from + pageSize - 1;
  const { data, error } = await supabase
    .from('novels')
    .select('id, title, genre, content, cover_emoji, reading_time_minutes')
    .order('id', { ascending: true })
    .range(from, to);
  if (error) throw new Error(error.message);
  return Array.isArray(data) ? data : [];
}

export async function fetchNovelQuestions(novelId: number): Promise<NovelQuestion[]> {
  const { data, error } = await supabase
    .from('novel_questions')
    .select('*')
    .eq('novel_id', novelId)
    .order('id', { ascending: true })
    .limit(10);
  if (error) throw new Error(error.message);
  return Array.isArray(data) ? data : [];
}

// --- Progress ---

export async function fetchUserProgress(deviceId: string): Promise<UserProgress[]> {
  const { data, error } = await supabase
    .from('user_progress')
    .select('*')
    .eq('device_id', deviceId)
    .order('id', { ascending: false })
    .limit(500);
  if (error) throw new Error(error.message);
  return Array.isArray(data) ? data : [];
}

export async function saveQuizProgress(
  deviceId: string,
  quizLevelId: number,
  score: number,
  total: number
): Promise<void> {
  const { error } = await supabase.from('user_progress').insert({
    device_id: deviceId,
    quiz_level_id: quizLevelId,
    quiz_score: score,
    quiz_total: total,
    quiz_completed_at: new Date().toISOString(),
  });
  if (error) throw new Error(error.message);
}

export async function saveNovelProgress(
  deviceId: string,
  novelId: number,
  score: number,
  total: number
): Promise<void> {
  const { error } = await supabase.from('user_progress').insert({
    device_id: deviceId,
    novel_id: novelId,
    novel_score: score,
    novel_total: total,
    novel_completed_at: new Date().toISOString(),
  });
  if (error) throw new Error(error.message);
}
