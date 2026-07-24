import { View, Text, FlatList, Pressable, ActivityIndicator } from 'react-native';
import { useRouter } from 'expo-router';
import type { RelativePathString } from 'expo-router';
import { useFocusEffect } from 'expo-router';
import { useCallback, useState, useRef } from 'react';
import { fetchQuizLevels } from '@/db/api';
import type { QuizLevel } from '@/types/types';
import { ChevronRight, Lock, CheckCircle } from 'lucide-react-native';
import { getDeviceId } from '@/lib/deviceId';
import { supabase } from '@/client/supabase';

export default function QuizTab() {
  const router = useRouter();
  const [levels, setLevels] = useState<QuizLevel[]>([]);
  const [loading, setLoading] = useState(true);
  const [loadingMore, setLoadingMore] = useState(false);
  const [completedLevels, setCompletedLevels] = useState<Set<number>>(new Set());
  const pageRef = useRef(0);
  const hasMoreRef = useRef(true);

  const loadLevels = useCallback(async (reset = false) => {
    if (reset) {
      pageRef.current = 0;
      hasMoreRef.current = true;
      setLoading(true);
    }
    if (!hasMoreRef.current) return;
    try {
      const page = reset ? 0 : pageRef.current;
      const data = await fetchQuizLevels(page, 30);
      if (data.length < 30) hasMoreRef.current = false;
      pageRef.current = page + 1;
      setLevels(prev => reset ? data : [...prev, ...data]);

      // Load completed levels
      const deviceId = getDeviceId();
      const { data: progress } = await supabase
        .from('user_progress')
        .select('quiz_level_id')
        .eq('device_id', deviceId)
        .not('quiz_completed_at', 'is', null);
      if (progress) {
        setCompletedLevels(new Set(progress.map((p: { quiz_level_id: number }) => p.quiz_level_id)));
      }
    } catch (e) {
      console.error(e);
    } finally {
      setLoading(false);
      setLoadingMore(false);
    }
  }, []);

  useFocusEffect(useCallback(() => { loadLevels(true); }, [loadLevels]));

  const handleEndReached = useCallback(() => {
    if (loadingMore || !hasMoreRef.current) return;
    setLoadingMore(true);
    loadLevels(false);
  }, [loadingMore, loadLevels]);

  if (loading) {
    return (
      <View className="flex-1 items-center justify-center bg-background">
        <ActivityIndicator color="#2d9e62" />
      </View>
    );
  }

  return (
    <View className="flex-1 bg-background">
      {/* Header */}
      <View className="px-6 pt-16 pb-4 border-b border-border">
        <Text className="text-xs text-muted-foreground font-medium uppercase tracking-widest mb-1">Challenge</Text>
        <Text className="text-3xl font-bold text-foreground tracking-tight">Quiz Levels</Text>
        <Text className="text-sm text-muted-foreground mt-1">{levels.length > 0 ? `${levels.length} levels loaded` : '2000+ levels'}</Text>
      </View>

      <FlatList
        data={levels}
        keyExtractor={item => String(item.id)}
        contentInsetAdjustmentBehavior="automatic"
        onEndReached={handleEndReached}
        onEndReachedThreshold={0.5}
        showsVerticalScrollIndicator={false}
        ListFooterComponent={loadingMore ? <ActivityIndicator color="#2d9e62" className="py-4" /> : null}
        renderItem={({ item }) => {
          const done = completedLevels.has(item.id);
          return (
            <Pressable
              className="active:opacity-70"
              onPress={() => router.push(`/(app)/quiz/${item.id}` as RelativePathString)}
            >
              <View className="flex-row items-center px-6 py-4 border-b border-border">
                {/* Level badge */}
                <View
                  className="w-10 h-10 rounded-xl items-center justify-center mr-4"
                  style={{ backgroundColor: done ? '#dcfce7' : '#f0fdf4' }}
                >
                  <Text className="text-xs font-bold" style={{ color: done ? '#16a34a' : '#6b7280' }}>
                    {item.level_number}
                  </Text>
                </View>
                <View className="flex-1">
                  <Text className="text-base font-semibold text-foreground">{item.title}</Text>
                  {item.description ? (
                    <Text className="text-xs text-muted-foreground mt-0.5" numberOfLines={1}>{item.description}</Text>
                  ) : null}
                </View>
                {done
                  ? <CheckCircle size={18} color="#16a34a" />
                  : <ChevronRight size={18} color="#9CA3AF" />
                }
              </View>
            </Pressable>
          );
        }}
      />
    </View>
  );
}
