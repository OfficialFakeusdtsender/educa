import { View, Text, FlatList, Pressable, ActivityIndicator, ListRenderItem } from 'react-native';
import { useLocalSearchParams, useRouter } from 'expo-router';
import type { RelativePathString } from 'expo-router';
import { useEffect, useState, useCallback } from 'react';
import { supabase } from '@/client/supabase';
import type { Novel } from '@/types/types';
import { ArrowLeft, Clock, ChevronRight } from 'lucide-react-native';

type Item =
  | { type: 'title'; text: string }
  | { type: 'paragraph'; text: string; index: number }
  | { type: 'cta' };

function buildItems(novel: Novel): Item[] {
  const paragraphs = novel.content
    .split(/\n+/)
    .map(p => p.trim())
    .filter(Boolean);
  const items: Item[] = [{ type: 'title', text: novel.title }];
  paragraphs.forEach((p, i) => items.push({ type: 'paragraph', text: p, index: i }));
  items.push({ type: 'cta' });
  return items;
}

export default function NovelReadScreen() {
  const { id } = useLocalSearchParams<{ id: string }>();
  const novelId = Number(id);
  const router = useRouter();
  const [novel, setNovel] = useState<Novel | null>(null);
  const [loading, setLoading] = useState(true);
  const [items, setItems] = useState<Item[]>([]);

  useEffect(() => {
    (async () => {
      try {
        const { data } = await supabase
          .from('novels')
          .select('*')
          .eq('id', novelId)
          .maybeSingle();
        if (data) {
          setNovel(data);
          setItems(buildItems(data));
        }
      } catch (e) {
        console.error(e);
      } finally {
        setLoading(false);
      }
    })();
  }, [novelId]);

  const renderItem: ListRenderItem<Item> = useCallback(({ item }) => {
    if (item.type === 'title') {
      return (
        <Text className="text-2xl font-bold text-foreground leading-tight mt-6 mb-4 px-6">
          {item.text}
        </Text>
      );
    }
    if (item.type === 'paragraph') {
      return (
        <Text className="text-base text-foreground leading-8 mb-3 px-6">
          {item.text}
        </Text>
      );
    }
    // CTA
    return (
      <View className="px-6 my-8">
        <Pressable
          onPress={() => router.push(`/(app)/novel/${novelId}/quiz` as RelativePathString)}
          className="active:opacity-70"
        >
          <View
            className="flex-row items-center justify-between bg-primary rounded-2xl p-5"
            style={{ borderCurve: 'continuous' } as object}
          >
            <View>
              <Text className="text-base font-bold text-primary-foreground">Test Your Knowledge</Text>
              <Text className="text-sm text-primary-foreground/80 mt-0.5">Answer comprehension questions</Text>
            </View>
            <ChevronRight size={22} color="#fff" />
          </View>
        </Pressable>
      </View>
    );
  }, [novelId, router]);

  if (loading) {
    return (
      <View className="flex-1 items-center justify-center bg-background">
        <ActivityIndicator color="#2d9e62" />
      </View>
    );
  }

  if (!novel) {
    return (
      <View className="flex-1 items-center justify-center bg-background px-6">
        <Text className="text-base text-foreground">Novel not found.</Text>
        <Pressable onPress={() => router.back()} className="mt-4 active:opacity-70">
          <Text className="text-primary font-semibold">Go Back</Text>
        </Pressable>
      </View>
    );
  }

  return (
    <View className="flex-1 bg-background">
      {/* Top nav */}
      <View className="flex-row items-center px-6 pt-14 pb-4 border-b border-border">
        <Pressable onPress={() => router.back()} className="active:opacity-70 mr-4">
          <ArrowLeft size={22} color="#111827" />
        </Pressable>
        <View className="flex-1">
          <Text className="text-base font-semibold text-foreground" numberOfLines={1}>{novel.title}</Text>
          <View className="flex-row items-center gap-2 mt-0.5">
            <Text className="text-xs text-muted-foreground">{novel.genre}</Text>
            <Clock size={11} color="#9CA3AF" />
            <Text className="text-xs text-muted-foreground">{novel.reading_time_minutes} min read</Text>
          </View>
        </View>
        <Text style={{ fontSize: 28 }}>{novel.cover_emoji}</Text>
      </View>

      <FlatList
        data={items}
        keyExtractor={(item, i) =>
          item.type === 'paragraph' ? `p-${item.index}` : item.type === 'title' ? 'title' : `cta-${i}`
        }
        renderItem={renderItem}
        contentInsetAdjustmentBehavior="automatic"
        showsVerticalScrollIndicator={false}
        initialNumToRender={8}
        maxToRenderPerBatch={6}
        windowSize={10}
        removeClippedSubviews
        ListFooterComponent={<View className="h-8" />}
      />
    </View>
  );
}
