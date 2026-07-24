import { View, Text, ScrollView, Pressable, ActivityIndicator } from 'react-native';
import { useLocalSearchParams, useRouter } from 'expo-router';
import type { RelativePathString } from 'expo-router';
import { useEffect, useState } from 'react';
import { fetchQuizQuestions, fetchQuizLevelById, fetchQuizLevelByNumber, saveQuizProgress } from '@/db/api';
import type { QuizQuestion, QuizLevel } from '@/types/types';
import { getDeviceId } from '@/lib/deviceId';
import { ArrowLeft, CheckCircle, XCircle, ChevronRight, ChevronLeft } from 'lucide-react-native';

const OPTIONS = ['A', 'B', 'C', 'D'] as const;

function getOptionText(q: QuizQuestion, opt: 'A' | 'B' | 'C' | 'D') {
  return opt === 'A' ? q.option_a : opt === 'B' ? q.option_b : opt === 'C' ? q.option_c : q.option_d;
}

export default function QuizScreen() {
  const { id } = useLocalSearchParams<{ id: string }>();
  const levelId = Number(id);
  const router = useRouter();

  const [questions, setQuestions] = useState<QuizQuestion[]>([]);
  const [levelInfo, setLevelInfo] = useState<QuizLevel | null>(null);
  const [adjacentLevels, setAdjacentLevels] = useState<{ prev: QuizLevel | null; next: QuizLevel | null }>({ prev: null, next: null });
  const [loading, setLoading] = useState(true);
  const [current, setCurrent] = useState(0);
  const [selected, setSelected] = useState<'A' | 'B' | 'C' | 'D' | null>(null);
  const [answers, setAnswers] = useState<Record<number, 'A' | 'B' | 'C' | 'D'>>({});
  const [finished, setFinished] = useState(false);
  const [score, setScore] = useState(0);
  const [saving, setSaving] = useState(false);

  useEffect(() => {
    (async () => {
      try {
        const [data, info] = await Promise.all([
          fetchQuizQuestions(levelId),
          fetchQuizLevelById(levelId),
        ]);
        setQuestions(data);
        setLevelInfo(info);
        // Fetch prev/next levels by level_number
        if (info) {
          const [prevData, nextData] = await Promise.all([
            fetchQuizLevelByNumber(info.level_number - 1),
            fetchQuizLevelByNumber(info.level_number + 1),
          ]);
          setAdjacentLevels({ prev: prevData, next: nextData });
        }
      } catch (e) {
        console.error(e);
      } finally {
        setLoading(false);
      }
    })();
  }, [levelId]);

  const q = questions[current];

  const handleSelect = (opt: 'A' | 'B' | 'C' | 'D') => {
    if (selected) return;
    setSelected(opt);
    setAnswers(prev => ({ ...prev, [current]: opt }));
  };

  const handleNext = async () => {
    if (current < questions.length - 1) {
      setCurrent(c => c + 1);
      setSelected(null);
    } else {
      const finalAnswers = { ...answers, [current]: selected! };
      let finalScore = 0;
      questions.forEach((ques, i) => { if (finalAnswers[i] === ques.correct_option) finalScore++; });
      setScore(finalScore);
      setFinished(true);
      setSaving(true);
      try {
        await saveQuizProgress(getDeviceId(), levelId, finalScore, questions.length);
      } catch (e) { console.error(e); }
      finally { setSaving(false); }
    }
  };

  const goToLevel = (level: QuizLevel) => {
    router.replace(`/(app)/quiz/${level.id}` as RelativePathString);
  };

  const resetQuiz = () => {
    setCurrent(0); setSelected(null); setAnswers({}); setFinished(false); setScore(0);
  };

  if (loading) {
    return <View className="flex-1 items-center justify-center bg-background"><ActivityIndicator color="#2d9e62" /></View>;
  }

  if (questions.length === 0) {
    return (
      <View className="flex-1 items-center justify-center bg-background px-6">
        <Text className="text-4xl mb-4">📭</Text>
        <Text className="text-base font-semibold text-foreground text-center">No questions for this level yet.</Text>
        <Pressable onPress={() => router.back()} className="mt-6 active:opacity-70">
          <Text className="text-primary font-semibold">Go Back</Text>
        </Pressable>
      </View>
    );
  }

  if (finished) {
    const pct = Math.round((score / questions.length) * 100);
    const passed = pct >= 70;
    return (
      <ScrollView className="flex-1 bg-background" contentInsetAdjustmentBehavior="automatic">
        <View className="flex-1 items-center justify-center px-6 pt-20 pb-10">
          <View className={`w-24 h-24 rounded-full items-center justify-center mb-6 ${passed ? 'bg-green-100' : 'bg-red-100'}`}>
            {passed
              ? <CheckCircle size={48} color="#16a34a" />
              : <XCircle size={48} color="#ef4444" />
            }
          </View>

          {/* Level info */}
          {levelInfo && (
            <Text className="text-xs text-muted-foreground uppercase tracking-widest mb-1">
              Level {levelInfo.level_number} — {levelInfo.title}
            </Text>
          )}
          <Text className="text-3xl font-bold text-foreground mb-2">{pct}%</Text>
          <Text className="text-lg font-semibold mb-1" style={{ color: passed ? '#16a34a' : '#ef4444' }}>
            {passed ? 'Great Job!' : 'Keep Practicing!'}
          </Text>
          <Text className="text-sm text-muted-foreground mb-8">
            {score} out of {questions.length} correct
          </Text>

          {saving && <ActivityIndicator color="#2d9e62" style={{ marginBottom: 16 }} />}

          {/* Navigation row: Prev → Try Again → Next */}
          <View className="w-full gap-3">
            {/* Try Again */}
            <Pressable onPress={resetQuiz} className="w-full active:opacity-70">
              <View className="bg-primary rounded-xl py-3 items-center">
                <Text className="text-base font-semibold text-primary-foreground">Try Again</Text>
              </View>
            </Pressable>

            {/* Prev / Next row */}
            <View className="flex-row gap-3">
              {adjacentLevels.prev ? (
                <Pressable
                  onPress={() => goToLevel(adjacentLevels.prev!)}
                  className="flex-1 active:opacity-70"
                >
                  <View className="flex-row items-center justify-center gap-2 border border-border rounded-xl py-3">
                    <ChevronLeft size={16} color="#6b7280" />
                    <View>
                      <Text className="text-xs text-muted-foreground text-center">Previous</Text>
                      <Text className="text-xs font-semibold text-foreground text-center" numberOfLines={1}>
                        Level {adjacentLevels.prev.level_number}
                      </Text>
                    </View>
                  </View>
                </Pressable>
              ) : (
                <View className="flex-1" />
              )}

              {adjacentLevels.next ? (
                <Pressable
                  onPress={() => goToLevel(adjacentLevels.next!)}
                  className="flex-1 active:opacity-70"
                >
                  <View className="flex-row items-center justify-center gap-2 border border-border rounded-xl py-3">
                    <View>
                      <Text className="text-xs text-muted-foreground text-center">Next</Text>
                      <Text className="text-xs font-semibold text-foreground text-center" numberOfLines={1}>
                        Level {adjacentLevels.next.level_number}
                      </Text>
                    </View>
                    <ChevronRight size={16} color="#6b7280" />
                  </View>
                </Pressable>
              ) : (
                <View className="flex-1" />
              )}
            </View>

            {/* Back to list */}
            <Pressable onPress={() => router.back()} className="items-center active:opacity-70 mt-1">
              <Text className="text-sm text-muted-foreground">Back to Levels</Text>
            </Pressable>
          </View>
        </View>
      </ScrollView>
    );
  }

  return (
    <View className="flex-1 bg-background">
      {/* Top nav */}
      <View className="flex-row items-center px-6 pt-14 pb-4">
        <Pressable onPress={() => router.back()} className="active:opacity-70 mr-4">
          <ArrowLeft size={22} color="#111827" />
        </Pressable>
        <View className="flex-1">
          <Text className="text-xs text-muted-foreground uppercase tracking-widest">Level {levelId}</Text>
          <Text className="text-base font-semibold text-foreground">
            Question {current + 1} / {questions.length}
          </Text>
        </View>
      </View>

      {/* Progress bar */}
      <View className="mx-6 h-1.5 bg-muted rounded-full overflow-hidden mb-6">
        <View
          className="h-full bg-primary rounded-full"
          style={{ width: `${((current + 1) / questions.length) * 100}%` }}
        />
      </View>

      <ScrollView className="flex-1 px-6" showsVerticalScrollIndicator={false}>
        {/* Question */}
        <View className="mb-6">
          <Text className="text-lg font-semibold text-foreground leading-relaxed">{q.question}</Text>
        </View>

        {/* Options */}
        <View className="gap-3">
          {OPTIONS.map(opt => {
            const isSelected = selected === opt;
            const isCorrect = q.correct_option === opt;
            const isWrong = isSelected && !isCorrect;

            let bg = '#f8fafc';
            let border = '#E5E7EB';
            let textColor = '#111827';

            if (selected) {
              if (isCorrect) { bg = '#f0fdf4'; border = '#16a34a'; textColor = '#15803d'; }
              else if (isWrong) { bg = '#fef2f2'; border = '#ef4444'; textColor = '#dc2626'; }
            } else if (isSelected) {
              bg = '#eff6ff'; border = '#3b82f6';
            }

            return (
              <Pressable
                key={opt}
                onPress={() => handleSelect(opt)}
                disabled={!!selected}
                className="active:opacity-80"
              >
                <View
                  className="flex-row items-center p-4 rounded-2xl border"
                  style={{ backgroundColor: bg, borderColor: border, borderCurve: 'continuous' } as object}
                >
                  <View
                    className="w-8 h-8 rounded-full items-center justify-center mr-3"
                    style={{ backgroundColor: selected && isCorrect ? '#dcfce7' : selected && isWrong ? '#fee2e2' : '#f1f5f9' }}
                  >
                    <Text className="text-sm font-bold" style={{ color: textColor }}>{opt}</Text>
                  </View>
                  <Text className="flex-1 text-sm font-medium leading-relaxed" style={{ color: textColor }}>
                    {getOptionText(q, opt)}
                  </Text>
                  {selected && isCorrect && <CheckCircle size={18} color="#16a34a" />}
                  {isWrong && <XCircle size={18} color="#ef4444" />}
                </View>
              </Pressable>
            );
          })}
        </View>

        {/* Explanation */}
        {selected && q.explanation && (
          <View className="mt-4 p-4 rounded-2xl bg-secondary border border-border" style={{ borderCurve: 'continuous' } as object}>
            <Text className="text-xs font-semibold text-muted-foreground uppercase tracking-wider mb-1">Explanation</Text>
            <Text className="text-sm text-foreground leading-relaxed">{q.explanation}</Text>
          </View>
        )}

        {/* Next button */}
        {selected && (
          <Pressable onPress={handleNext} className="mt-6 mb-8 active:opacity-70">
            <View className="bg-primary rounded-xl py-3 items-center">
              <Text className="text-base font-semibold text-primary-foreground">
                {current < questions.length - 1 ? 'Next Question' : 'See Results'}
              </Text>
            </View>
          </Pressable>
        )}
        <View className="h-8" />
      </ScrollView>
    </View>
  );
}
