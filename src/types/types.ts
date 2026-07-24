export interface QuizLevel {
  id: number;
  level_number: number;
  title: string;
  description: string | null;
}

export interface QuizQuestion {
  id: number;
  level_id: number;
  question: string;
  option_a: string;
  option_b: string;
  option_c: string;
  option_d: string;
  correct_option: 'A' | 'B' | 'C' | 'D';
  explanation: string | null;
}

export interface Novel {
  id: number;
  title: string;
  genre: string;
  content: string;
  cover_emoji: string;
  reading_time_minutes: number;
}

export interface NovelQuestion {
  id: number;
  novel_id: number;
  question: string;
  option_a: string;
  option_b: string;
  option_c: string;
  option_d: string;
  correct_option: 'A' | 'B' | 'C' | 'D';
}

export interface UserProgress {
  id: number;
  device_id: string;
  quiz_level_id: number | null;
  quiz_score: number;
  quiz_total: number;
  quiz_completed_at: string | null;
  novel_id: number | null;
  novel_score: number;
  novel_total: number;
  novel_completed_at: string | null;
}
