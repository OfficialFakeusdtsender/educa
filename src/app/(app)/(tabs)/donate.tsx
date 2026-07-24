import { ScrollView, View, Text, Pressable, Linking } from 'react-native';
import { Heart, Coffee, ExternalLink, Sparkles } from 'lucide-react-native';

const PAYPAL_EMAIL = 'chideradera01@gmail.com';
const PAYPAL_URL = `https://www.paypal.com/paypalme/chideradera01`;

const reasons = [
  { emoji: '📚', text: 'Keep novels and stories free for every child' },
  { emoji: '🧠', text: 'Add hundreds more quiz levels and subjects' },
  { emoji: '🔊', text: 'Improve the text-to-speech and pronunciation features' },
  { emoji: '🌍', text: 'Make education accessible to learners everywhere' },
];

export default function DonateTab() {
  const openPayPal = () => {
    Linking.openURL(PAYPAL_URL).catch(() => {
      Linking.openURL(`https://paypal.me/${PAYPAL_EMAIL}`);
    });
  };

  return (
    <ScrollView
      className="flex-1 bg-background"
      contentInsetAdjustmentBehavior="automatic"
      showsVerticalScrollIndicator={false}
    >
      {/* Header */}
      <View className="px-6 pt-16 pb-6">
        <Text className="text-xs text-muted-foreground font-medium uppercase tracking-widest mb-1">
          Support Us
        </Text>
        <Text className="text-3xl font-bold text-foreground tracking-tight">
          Keep Learning Free
        </Text>
        <Text className="text-sm text-muted-foreground mt-2 leading-relaxed">
          Everyday Edu is built with love and made entirely free for learners of all ages.
          If it has helped you, consider buying us a coffee.
        </Text>
      </View>

      {/* Heart graphic */}
      <View className="items-center py-8">
        <View
          className="w-24 h-24 rounded-full items-center justify-center"
          style={{ backgroundColor: '#fef2f2' }}
        >
          <Heart size={44} color="#ef4444" fill="#ef4444" />
        </View>
        <Text className="text-base font-semibold text-foreground mt-4">
          Every contribution matters
        </Text>
        <Text className="text-sm text-muted-foreground mt-1 text-center px-10">
          Even the smallest donation helps keep this app running and growing.
        </Text>
      </View>

      {/* What your donation supports */}
      <View className="px-6 mb-8">
        <Text className="text-xs font-semibold text-muted-foreground uppercase tracking-widest mb-4">
          Your donation helps us
        </Text>
        <View className="gap-3">
          {reasons.map((r, i) => (
            <View
              key={i}
              className="flex-row items-center p-4 rounded-2xl border border-border bg-card"
              style={{ borderCurve: 'continuous' } as object}
            >
              <Text style={{ fontSize: 22, marginRight: 12 }}>{r.emoji}</Text>
              <Text className="flex-1 text-sm text-foreground leading-relaxed">{r.text}</Text>
            </View>
          ))}
        </View>
      </View>

      {/* Donate button */}
      <View className="px-6 mb-6">
        <Pressable
          onPress={openPayPal}
          className="active:opacity-70"
        >
          <View
            className="flex-row items-center justify-center gap-3 bg-primary rounded-2xl py-4"
            style={{ borderCurve: 'continuous' } as object}
          >
            <Coffee size={20} color="#fff" />
            <Text className="text-base font-bold text-primary-foreground">
              Donate via PayPal
            </Text>
            <ExternalLink size={16} color="#fff" />
          </View>
        </Pressable>
        <Text className="text-xs text-muted-foreground text-center mt-3">
          Sends you to paypal.me — safe and secure
        </Text>
      </View>

      {/* PayPal address */}
      <View className="px-6 mb-8">
        <View
          className="rounded-2xl border border-border p-4 items-center"
          style={{ borderCurve: 'continuous' } as object}
        >
          <Text className="text-xs text-muted-foreground uppercase tracking-widest mb-1">
            PayPal address
          </Text>
          <Text className="text-sm font-semibold text-foreground">{PAYPAL_EMAIL}</Text>
        </View>
      </View>

      {/* Thank you */}
      <View className="px-6 pb-16">
        <View
          className="rounded-2xl bg-green-50 border border-green-100 p-5 items-center"
          style={{ borderCurve: 'continuous' } as object}
        >
          <Sparkles size={22} color="#2d9e62" style={{ marginBottom: 8 }} />
          <Text className="text-sm font-semibold text-foreground text-center mb-1">
            Thank you for believing in free education
          </Text>
          <Text className="text-xs text-muted-foreground text-center leading-relaxed">
            Whether you donate or simply share the app with a friend, you are helping
            a child somewhere learn something new today.
          </Text>
        </View>
      </View>
    </ScrollView>
  );
}
