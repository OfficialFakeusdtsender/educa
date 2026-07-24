import { View, Text, ScrollView, ActivityIndicator, Pressable } from 'react-native';
import { useFocusEffect } from 'expo-router';
import { useCallback, useState } from 'react';
import { fetchUserProgress } from '@/db/api';
import type { UserProgress } from '@/types/types';
import { getDeviceId } from '@/lib/deviceId';
import { Trophy, Star, BookOpen, TrendingUp } from 'lucide-react-native';

interface Stats {
  quizCompleted: number;
  quizTotalScore: number;
  quizTotalPossible: number;
  novelCompleted: number;
  novelTotalScore: number;
  novelTotalPossible: number;
  recentQuiz: UserProgress[];
  recentNovels: UserProgress[];
}

function computeStats(data: UserProgress[]): Stats {
  const quizEntries = data.filter(d => d.quiz_level_id !== null);
  const novelEntries = data.filter(d => d.novel_id !== null);
  return {
    quizCompleted: quizEntries.length,
    quizTotalScore: quizEntries.reduce((s, d) => s + (d.quiz_score || 0), 0),
    quizTotalPossible: quizEntries.reduce((s, d) => s + (d.quiz_total || 0), 0),
    novelCompleted: novelEntries.length,
    novelTotalScore: novelEntries.reduce((s, d) => s + (d.novel_score || 0), 0),
    novelTotalPossible: novelEntries.reduce((s, d) => s + (d.novel_total || 0), 0),
    recentQuiz: quizEntries.slice(0, 5),
    recentNovels: novelEntries.slice(0, 5),
  };
}

function pct(score: number, total: number) {
  if (total === 0) return 0;
  return Math.round((score / total) * 100);
}

export default function ScoresTab() {
  const [stats, setStats] = useState<Stats | null>(null);
  const [loading, setLoading] = useState(true);

  useFocusEffect(useCallback(() => {
    (async () => {
      setLoading(true);
      try {
        const deviceId = getDeviceId();
        const data = await fetchUserProgress(deviceId);
        setStats(computeStats(data));
      } catch (e) {
        console.error(e);
      } finally {
        setLoading(false);
      }
    })();
  }, []));

  if (loading) {
    return <View className="flex-1 items-center justify-center bg-background"><ActivityIndicator color="#2d9e62" /></View>;
  }

  const s = stats!;
  const quizPct = pct(s.quizTotalScore, s.quizTotalPossible);
  const novelPct = pct(s.novelTotalScore, s.novelTotalPossible);
  const overallPct = pct(s.quizTotalScore + s.novelTotalScore, s.quizTotalPossible + s.novelTotalPossible);

  return (
    <ScrollView
      className="flex-1 bg-background"
      contentInsetAdjustmentBehavior="automatic"
      showsVerticalScrollIndicator={false}
    >
      {/* Header */}
      <View className="px-6 pt-16 pb-6 border-b border-border">
        <Text className="text-xs text-muted-foreground font-medium uppercase tracking-widest mb-1">Progress</Text>
        <Text className="text-3xl font-bold text-foreground tracking-tight">My Scores</Text>
      </View>

      {/* Overall score */}
      <View className="px-6 pt-6 pb-2">
        <View className="rounded-2xl border border-border p-6 items-center" style={{ borderCurve: 'continuous' } as object}>
          <View className="w-16 h-16 rounded-full bg-primary items-center justify-center mb-3">
            <Trophy size={28} color="#fff" />
          </View>
          <Text className="text-4xl font-bold text-foreground">{overallPct}%</Text>
          <Text className="text-sm text-muted-foreground mt-1">Overall Accuracy</Text>
          <Text className="text-xs text-muted-foreground mt-1">
            {s.quizTotalScore + s.novelTotalScore} / {s.quizTotalPossible + s.novelTotalPossible} correct
          </Text>
        </View>
      </View>

      {/* Stat cards */}
      <View className="flex-row px-6 pt-4 gap-4">
        <View className="flex-1 rounded-2xl border border-border p-4" style={{ borderCurve: 'continuous' } as object}>
          <View className="w-10 h-10 rounded-xl bg-amber-50 items-center justify-center mb-3">
            <Star size={20} color="#f59e0b" />
          </View>
          <Text className="text-2xl font-bold text-foreground">{s.quizCompleted}</Text>
          <Text className="text-xs text-muted-foreground mt-0.5">Quiz levels done</Text>
          <View className="mt-3 h-1.5 bg-muted rounded-full overflow-hidden">
            <View className="h-full bg-amber-400 rounded-full" style={{ width: `${Math.min(quizPct, 100)}%` }} />
          </View>
          <Text className="text-xs text-muted-foreground mt-1">{quizPct}% accuracy</Text>
        </View>

        <View className="flex-1 rounded-2xl border border-border p-4" style={{ borderCurve: 'continuous' } as object}>
          <View className="w-10 h-10 rounded-xl bg-blue-50 items-center justify-center mb-3">
            <BookOpen size={20} color="#3b82f6" />
          </View>
          <Text className="text-2xl font-bold text-foreground">{s.novelCompleted}</Text>
          <Text className="text-xs text-muted-foreground mt-0.5">Novels completed</Text>
          <View className="mt-3 h-1.5 bg-muted rounded-full overflow-hidden">
            <View className="h-full bg-blue-400 rounded-full" style={{ width: `${Math.min(novelPct, 100)}%` }} />
          </View>
          <Text className="text-xs text-muted-foreground mt-1">{novelPct}% accuracy</Text>
        </View>
      </View>

      {/* Recent Quiz activity */}
      {s.recentQuiz.length > 0 && (
        <View className="px-6 pt-6">
          <View className="flex-row items-center gap-2 mb-3">
            <TrendingUp size={16} color="#9CA3AF" />
            <Text className="text-sm font-semibold text-muted-foreground uppercase tracking-wider">Recent Quizzes</Text>
          </View>
          <View className="rounded-2xl border border-border overflow-hidden" style={{ borderCurve: 'continuous' } as object}>
            {s.recentQuiz.map((item, idx) => (
              <View key={item.id} className={`flex-row items-center justify-between px-4 py-3 ${idx < s.recentQuiz.length - 1 ? 'border-b border-border' : ''}`}>
                <Text className="text-sm text-foreground font-medium">Level {item.quiz_level_id}</Text>
                <View className="flex-row items-center gap-2">
                  <Text className="text-sm font-bold" style={{ color: pct(item.quiz_score, item.quiz_total) >= 70 ? '#16a34a' : '#ef4444' }}>
                    {item.quiz_score}/{item.quiz_total}
                  </Text>
                  <View className="px-2 py-0.5 rounded-full" style={{ backgroundColor: pct(item.quiz_score, item.quiz_total) >= 70 ? '#dcfce7' : '#fee2e2' }}>
                    <Text className="text-xs font-semibold" style={{ color: pct(item.quiz_score, item.quiz_total) >= 70 ? '#16a34a' : '#ef4444' }}>
                      {pct(item.quiz_score, item.quiz_total)}%
                    </Text>
                  </View>
                </View>
              </View>
            ))}
          </View>
        </View>
      )}

      {/* Recent Novels activity */}
      {s.recentNovels.length > 0 && (
        <View className="px-6 pt-6 pb-12">
          <View className="flex-row items-center gap-2 mb-3">
            <BookOpen size={16} color="#9CA3AF" />
            <Text className="text-sm font-semibold text-muted-foreground uppercase tracking-wider">Recent Novels</Text>
          </View>
          <View className="rounded-2xl border border-border overflow-hidden" style={{ borderCurve: 'continuous' } as object}>
            {s.recentNovels.map((item, idx) => (
              <View key={item.id} className={`flex-row items-center justify-between px-4 py-3 ${idx < s.recentNovels.length - 1 ? 'border-b border-border' : ''}`}>
                <Text className="text-sm text-foreground font-medium">Novel #{item.novel_id}</Text>
                <View className="flex-row items-center gap-2">
                  <Text className="text-sm font-bold" style={{ color: pct(item.novel_score, item.novel_total) >= 70 ? '#16a34a' : '#ef4444' }}>
                    {item.novel_score}/{item.novel_total}
                  </Text>
                  <View className="px-2 py-0.5 rounded-full" style={{ backgroundColor: pct(item.novel_score, item.novel_total) >= 70 ? '#dcfce7' : '#fee2e2' }}>
                    <Text className="text-xs font-semibold" style={{ color: pct(item.novel_score, item.novel_total) >= 70 ? '#16a34a' : '#ef4444' }}>
                      {pct(item.novel_score, item.novel_total)}%
                    </Text>
                  </View>
                </View>
              </View>
            ))}
          </View>
        </View>
      )}

      {s.quizCompleted === 0 && s.novelCompleted === 0 && (
        <View className="px-6 pt-8 pb-12 items-center">
          <Text className="text-4xl mb-4">🎯</Text>
          <Text className="text-base font-semibold text-foreground text-center">No activity yet</Text>
          <Text className="text-sm text-muted-foreground text-center mt-2">Complete a quiz or read a novel to see your scores here.</Text>
        </View>
      )}
    </ScrollView>
  );
}
