import { View, Text, FlatList, Pressable, ActivityIndicator } from 'react-native';
import { useRouter } from 'expo-router';
import type { RelativePathString } from 'expo-router';
import { useFocusEffect } from 'expo-router';
import { useCallback, useState, useRef } from 'react';
import { fetchNovels } from '@/db/api';
import type { Novel } from '@/types/types';
import { ChevronRight, Clock, CheckCircle } from 'lucide-react-native';
import { getDeviceId } from '@/lib/deviceId';
import { supabase } from '@/client/supabase';

export default function NovelsTab() {
  const router = useRouter();
  const [novels, setNovels] = useState<Novel[]>([]);
  const [loading, setLoading] = useState(true);
  const [loadingMore, setLoadingMore] = useState(false);
  const [completedNovels, setCompletedNovels] = useState<Set<number>>(new Set());
  const pageRef = useRef(0);
  const hasMoreRef = useRef(true);

  const loadNovels = useCallback(async (reset = false) => {
    if (reset) { pageRef.current = 0; hasMoreRef.current = true; setLoading(true); }
    if (!hasMoreRef.current) return;
    try {
      const page = reset ? 0 : pageRef.current;
      const data = await fetchNovels(page, 20);
      if (data.length < 20) hasMoreRef.current = false;
      pageRef.current = page + 1;
      setNovels(prev => reset ? data : [...prev, ...data]);

      const deviceId = getDeviceId();
      const { data: progress } = await supabase
        .from('user_progress')
        .select('novel_id')
        .eq('device_id', deviceId)
        .not('novel_completed_at', 'is', null);
      if (progress) {
        setCompletedNovels(new Set(progress.map((p: { novel_id: number }) => p.novel_id)));
      }
    } catch (e) {
      console.error(e);
    } finally {
      setLoading(false);
      setLoadingMore(false);
    }
  }, []);

  useFocusEffect(useCallback(() => { loadNovels(true); }, [loadNovels]));

  const handleEndReached = useCallback(() => {
    if (loadingMore || !hasMoreRef.current) return;
    setLoadingMore(true);
    loadNovels(false);
  }, [loadingMore, loadNovels]);

  if (loading) {
    return <View className="flex-1 items-center justify-center bg-background"><ActivityIndicator color="#2d9e62" /></View>;
  }

  return (
    <View className="flex-1 bg-background">
      <View className="px-6 pt-16 pb-4 border-b border-border">
        <Text className="text-xs text-muted-foreground font-medium uppercase tracking-widest mb-1">Read & Learn</Text>
        <Text className="text-3xl font-bold text-foreground tracking-tight">Novels</Text>
        <Text className="text-sm text-muted-foreground mt-1">500 educational stories</Text>
      </View>

      <FlatList
        data={novels}
        keyExtractor={item => String(item.id)}
        contentInsetAdjustmentBehavior="automatic"
        onEndReached={handleEndReached}
        onEndReachedThreshold={0.5}
        showsVerticalScrollIndicator={false}
        ListFooterComponent={loadingMore ? <ActivityIndicator color="#2d9e62" className="py-4" /> : null}
        renderItem={({ item }) => {
          const done = completedNovels.has(item.id);
          return (
            <Pressable
              className="active:opacity-70"
              onPress={() => router.push(`/(app)/novel/${item.id}` as RelativePathString)}
            >
              <View className="flex-row items-center px-6 py-4 border-b border-border">
                <View
                  className="w-12 h-12 rounded-2xl items-center justify-center mr-4"
                  style={{ backgroundColor: done ? '#dcfce7' : '#f8fafc' }}
                >
                  <Text style={{ fontSize: 22 }}>{item.cover_emoji}</Text>
                </View>
                <View className="flex-1 mr-2">
                  <Text className="text-base font-semibold text-foreground" numberOfLines={1}>{item.title}</Text>
                  <View className="flex-row items-center gap-2 mt-0.5">
                    <Text className="text-xs text-muted-foreground">{item.genre}</Text>
                    <View className="flex-row items-center gap-1">
                      <Clock size={11} color="#9CA3AF" />
                      <Text className="text-xs text-muted-foreground">{item.reading_time_minutes} min</Text>
                    </View>
                  </View>
                </View>
                {done ? <CheckCircle size={18} color="#16a34a" /> : <ChevronRight size={18} color="#9CA3AF" />}
              </View>
            </Pressable>
          );
        }}
      />
    </View>
  );
}
