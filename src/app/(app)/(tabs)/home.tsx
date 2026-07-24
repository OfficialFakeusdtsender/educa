import { ScrollView, Text, View, Pressable } from 'react-native';
import { useRouter } from 'expo-router';
import type { RelativePathString } from 'expo-router';
import { Star, BookOpen, Mic, Trophy, ArrowRight, Heart } from 'lucide-react-native';

const features = [
  {
    icon: Star,
    color: '#f59e0b',
    bg: '#fffbeb',
    title: 'Quiz Levels',
    subtitle: '2000+ levels of learning',
    route: '/(app)/(tabs)/quiz',
  },
  {
    icon: BookOpen,
    color: '#3b82f6',
    bg: '#eff6ff',
    title: 'Educational Novels',
    subtitle: '500 stories to explore',
    route: '/(app)/(tabs)/novels',
  },
  {
    icon: Mic,
    color: '#8b5cf6',
    bg: '#f5f3ff',
    title: 'Learn to Read',
    subtitle: 'From A to Z and beyond',
    route: '/(app)/(tabs)/learn',
  },
  {
    icon: Trophy,
    color: '#2d9e62',
    bg: '#f0fdf4',
    title: 'My Scores',
    subtitle: 'Track your progress',
    route: '/(app)/(tabs)/scores',
  },
  {
    icon: Heart,
    color: '#ef4444',
    bg: '#fef2f2',
    title: 'Support Us',
    subtitle: 'Donate to keep learning free',
    route: '/(app)/(tabs)/donate',
  },
];

export default function HomeTab() {
  const router = useRouter();

  return (
    <ScrollView
      className="flex-1 bg-background"
      contentInsetAdjustmentBehavior="automatic"
      showsVerticalScrollIndicator={false}
    >
      {/* Header */}
      <View className="px-6 pt-16 pb-8">
        <Text className="text-sm text-muted-foreground font-medium tracking-widest uppercase mb-1">
          Welcome to
        </Text>
        <Text className="text-4xl font-bold text-foreground tracking-tight">
          Everyday Edu
        </Text>
        <Text className="text-base text-muted-foreground mt-2 leading-relaxed">
          Learn something new every day.
        </Text>
      </View>

      {/* Feature Cards */}
      <View className="px-6 gap-4 pb-12">
        {features.map((f) => {
          const Icon = f.icon;
          return (
            <Pressable
              key={f.route}
              onPress={() => router.push(f.route as RelativePathString)}
              className="active:opacity-70"
            >
              <View
                className="flex-row items-center p-5 rounded-2xl border border-border"
                style={{ backgroundColor: f.bg, borderCurve: 'continuous' } as object}
              >
                <View
                  className="w-12 h-12 rounded-2xl items-center justify-center mr-4"
                  style={{ backgroundColor: f.color + '22' }}
                >
                  <Icon size={24} color={f.color} />
                </View>
                <View className="flex-1">
                  <Text className="text-base font-semibold text-foreground">{f.title}</Text>
                  <Text className="text-sm text-muted-foreground mt-0.5">{f.subtitle}</Text>
                </View>
                <ArrowRight size={18} color="#9CA3AF" />
              </View>
            </Pressable>
          );
        })}
      </View>

      {/* Pronunciation tip card */}
      <View className="px-6 pb-10">
        <View className="border border-border rounded-2xl p-5" style={{ borderCurve: 'continuous' } as object}>
          <Text className="text-xs font-semibold text-muted-foreground uppercase tracking-widest mb-2">
            Word Pronunciation
          </Text>
          <Text className="text-sm text-foreground leading-relaxed">
            Tap the{' '}
            <Text className="font-semibold text-primary">Learn</Text>
            {' '}tab, then scroll to the Pronounce section to hear any word spoken aloud.
          </Text>
        </View>
      </View>
    </ScrollView>
  );
}
