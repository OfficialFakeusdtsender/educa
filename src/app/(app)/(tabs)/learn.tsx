import { View, Text, ScrollView, TextInput, Pressable, ActivityIndicator } from 'react-native';
import { useState, useRef } from 'react';
import { useAudioPlayer } from 'expo-audio';
import { supabase } from '@/client/supabase';
import { Volume2, ChevronRight } from 'lucide-react-native';

// Letters A–Z data
const LETTERS = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'.split('');

const LETTER_EXAMPLES: Record<string, string> = {
  A: 'Apple', B: 'Ball', C: 'Cat', D: 'Dog', E: 'Egg',
  F: 'Fish', G: 'Goat', H: 'Hat', I: 'Ice', J: 'Jar',
  K: 'Kite', L: 'Lion', M: 'Moon', N: 'Nest', O: 'Owl',
  P: 'Pen', Q: 'Queen', R: 'Rain', S: 'Sun', T: 'Tree',
  U: 'Umbrella', V: 'Van', W: 'Wind', X: 'X-ray', Y: 'Yarn', Z: 'Zebra',
};

const WORD_COMBOS = [
  { combo: 'ab', words: ['able', 'about', 'above'] },
  { combo: 'ac', words: ['act', 'acid', 'acorn'] },
  { combo: 'ad', words: ['add', 'adult', 'admit'] },
  { combo: 'an', words: ['ant', 'and', 'any'] },
  { combo: 'at', words: ['at', 'atom', 'atlas'] },
  { combo: 'ba', words: ['ball', 'back', 'bat'] },
  { combo: 'be', words: ['bed', 'bell', 'best'] },
  { combo: 'ca', words: ['cat', 'cab', 'can'] },
  { combo: 'co', words: ['cod', 'cop', 'cot'] },
  { combo: 'da', words: ['day', 'dash', 'dad'] },
  { combo: 'de', words: ['den', 'desk', 'dew'] },
  { combo: 'ea', words: ['ear', 'eat', 'each'] },
  { combo: 'ed', words: ['edge', 'edit', 'end'] },
  { combo: 'en', words: ['end', 'enter', 'enjoy'] },
  { combo: 'fa', words: ['fat', 'fan', 'far'] },
  { combo: 'fi', words: ['fig', 'fin', 'fit'] },
  { combo: 'go', words: ['got', 'gold', 'good'] },
  { combo: 'ha', words: ['had', 'hat', 'has'] },
  { combo: 'he', words: ['hen', 'help', 'her'] },
  { combo: 'in', words: ['ink', 'inn', 'into'] },
  { combo: 'it', words: ['itch', 'item', 'its'] },
  { combo: 'la', words: ['lap', 'last', 'lamp'] },
  { combo: 'ma', words: ['map', 'mat', 'mad'] },
  { combo: 'me', words: ['men', 'met', 'mesh'] },
  { combo: 'mo', words: ['mop', 'mob', 'mom'] },
  { combo: 'na', words: ['nap', 'nab', 'nag'] },
  { combo: 'no', words: ['nod', 'not', 'nor'] },
  { combo: 'ob', words: ['obey', 'object', 'odd'] },
  { combo: 'on', words: ['one', 'only', 'open'] },
  { combo: 'pa', words: ['pat', 'pan', 'pad'] },
  { combo: 'pe', words: ['pen', 'pet', 'peg'] },
  { combo: 'ra', words: ['ran', 'rap', 'rat'] },
  { combo: 're', words: ['red', 'rest', 'read'] },
  { combo: 'sa', words: ['sat', 'sap', 'sad'] },
  { combo: 'se', words: ['set', 'sell', 'sent'] },
  { combo: 'si', words: ['sit', 'sip', 'six'] },
  { combo: 'st', words: ['stop', 'step', 'stem'] },
  { combo: 'ta', words: ['tap', 'tan', 'tab'] },
  { combo: 'te', words: ['ten', 'tell', 'test'] },
  { combo: 'th', words: ['the', 'this', 'that'] },
  { combo: 'ti', words: ['tin', 'tip', 'tilt'] },
  { combo: 'to', words: ['top', 'ton', 'tot'] },
  { combo: 'un', words: ['under', 'until', 'undo'] },
  { combo: 'up', words: ['upon', 'upset', 'update'] },
  { combo: 'wa', words: ['wag', 'war', 'was'] },
  { combo: 'we', words: ['web', 'well', 'went'] },
  { combo: 'wi', words: ['win', 'wit', 'will'] },
];

export default function LearnTab() {
  const [pronounceWord, setPronounceWord] = useState('');
  const [pronouncing, setPronouncing] = useState(false);
  const [pronounceError, setPronounceError] = useState('');
  const [selectedLetter, setSelectedLetter] = useState<string | null>(null);
  const [expandedCombo, setExpandedCombo] = useState<string | null>(null);
  const audioUrlRef = useRef<string | null>(null);
  const player = useAudioPlayer(audioUrlRef.current ? { uri: audioUrlRef.current } : null);

  const handlePronounce = async (word?: string) => {
    const text = (word ?? pronounceWord).trim();
    if (!text) { setPronounceError('Please enter a word first.'); return; }
    setPronouncing(true);
    setPronounceError('');
    try {
      const { data, error } = await supabase.functions.invoke('text-to-speech', {
        body: { input: text, voice: 'heart', response_format: 'mp3' },
      });
      if (error) {
        const msg = await error?.context?.text?.();
        throw new Error(msg || error.message);
      }
      audioUrlRef.current = data.audioUrl;
      player.replace({ uri: data.audioUrl });
      player.play();
    } catch (e: unknown) {
      setPronounceError(e instanceof Error ? e.message : 'Pronunciation failed. Please try again.');
    } finally {
      setPronouncing(false);
    }
  };

  return (
    <ScrollView
      className="flex-1 bg-background"
      contentInsetAdjustmentBehavior="automatic"
      showsVerticalScrollIndicator={false}
    >
      {/* Header */}
      <View className="px-6 pt-16 pb-6 border-b border-border">
        <Text className="text-xs text-muted-foreground font-medium uppercase tracking-widest mb-1">Foundations</Text>
        <Text className="text-3xl font-bold text-foreground tracking-tight">Learn to Read</Text>
        <Text className="text-sm text-muted-foreground mt-1">From letters to words</Text>
      </View>

      {/* ── SECTION 1: Letters A–Z ── */}
      <View className="px-6 pt-6">
        <Text className="text-lg font-bold text-foreground mb-1">The Alphabet</Text>
        <Text className="text-sm text-muted-foreground mb-4">Tap a letter to learn it</Text>
        <View className="flex-row flex-wrap gap-2">
          {LETTERS.map(letter => (
            <Pressable
              key={letter}
              onPress={() => setSelectedLetter(selectedLetter === letter ? null : letter)}
              className="active:opacity-70"
            >
              <View
                className="w-11 h-11 rounded-xl items-center justify-center border"
                style={{
                  backgroundColor: selectedLetter === letter ? '#2d9e62' : '#f8fafc',
                  borderColor: selectedLetter === letter ? '#2d9e62' : '#E5E7EB',
                }}
              >
                <Text
                  className="text-base font-bold"
                  style={{ color: selectedLetter === letter ? '#fff' : '#111827' }}
                >
                  {letter}
                </Text>
              </View>
            </Pressable>
          ))}
        </View>

        {/* Letter detail card */}
        {selectedLetter && (
          <View className="mt-4 rounded-2xl border border-border p-5" style={{ borderCurve: 'continuous', backgroundColor: '#f0fdf4' } as object}>
            <View className="flex-row items-center gap-4">
              <Text style={{ fontSize: 48 }}>{selectedLetter}</Text>
              <View className="flex-1">
                <Text className="text-xs text-muted-foreground uppercase tracking-wider mb-1">Lowercase</Text>
                <Text style={{ fontSize: 40, color: '#2d9e62', fontWeight: '600' }}>{selectedLetter.toLowerCase()}</Text>
              </View>
            </View>
            <View className="mt-3 flex-row items-center justify-between">
              <Text className="text-base text-foreground">
                <Text className="font-semibold">{selectedLetter}</Text> is for{' '}
                <Text className="font-semibold text-primary">{LETTER_EXAMPLES[selectedLetter]}</Text>
              </Text>
              <Pressable
                onPress={() => handlePronounce(selectedLetter)}
                className="active:opacity-70"
                disabled={pronouncing}
              >
                <View className="w-9 h-9 rounded-full bg-primary items-center justify-center">
                  <Volume2 size={16} color="#fff" />
                </View>
              </Pressable>
            </View>
          </View>
        )}
      </View>

      {/* ── SECTION 2: Word Combinations ── */}
      <View className="px-6 pt-8">
        <Text className="text-lg font-bold text-foreground mb-1">Word Combinations</Text>
        <Text className="text-sm text-muted-foreground mb-4">Common letter pairs and words they form</Text>
        <View className="rounded-2xl border border-border overflow-hidden" style={{ borderCurve: 'continuous' } as object}>
          {WORD_COMBOS.map((item, idx) => (
            <View key={item.combo}>
              <Pressable
                className="active:opacity-70"
                onPress={() => setExpandedCombo(expandedCombo === item.combo ? null : item.combo)}
              >
                <View className={`flex-row items-center justify-between px-4 py-3 ${idx < WORD_COMBOS.length - 1 ? 'border-b border-border' : ''}`}>
                  <View className="flex-row items-center gap-3">
                    <View className="w-10 h-10 rounded-lg bg-secondary items-center justify-center">
                      <Text className="text-base font-bold text-primary">{item.combo}</Text>
                    </View>
                    <Text className="text-sm text-muted-foreground">{item.words.join(', ')}</Text>
                  </View>
                  <ChevronRight
                    size={16}
                    color="#9CA3AF"
                    style={{ transform: [{ rotate: expandedCombo === item.combo ? '90deg' : '0deg' }] }}
                  />
                </View>
              </Pressable>
              {expandedCombo === item.combo && (
                <View className="px-4 pb-3 bg-card border-b border-border">
                  <View className="flex-row flex-wrap gap-2 pt-2">
                    {item.words.map(word => (
                      <Pressable key={word} onPress={() => handlePronounce(word)} className="active:opacity-70">
                        <View className="flex-row items-center gap-1 px-3 py-1.5 rounded-full bg-primary/10 border border-primary/20">
                          <Text className="text-sm font-medium text-primary">{word}</Text>
                          <Volume2 size={12} color="#2d9e62" />
                        </View>
                      </Pressable>
                    ))}
                  </View>
                </View>
              )}
            </View>
          ))}
        </View>
      </View>

      {/* ── SECTION 3: Word Pronunciation ── */}
      <View className="px-6 pt-8 pb-12">
        <Text className="text-lg font-bold text-foreground mb-1">Word Pronunciation</Text>
        <Text className="text-sm text-muted-foreground mb-4">Type any word and hear it spoken</Text>
        <View className="rounded-2xl border border-border p-5" style={{ borderCurve: 'continuous' } as object}>
          <TextInput
            value={pronounceWord}
            onChangeText={text => { setPronounceWord(text); setPronounceError(''); }}
            placeholder="Enter a word…"
            placeholderTextColor="#9CA3AF"
            className="text-base text-foreground border border-border rounded-xl px-4 py-3 mb-4"
            autoCapitalize="none"
            autoCorrect={false}
            returnKeyType="done"
            onSubmitEditing={() => handlePronounce()}
          />
          {pronounceError ? (
            <Text className="text-sm text-destructive mb-3">{pronounceError}</Text>
          ) : null}
          <Pressable
            onPress={() => handlePronounce()}
            disabled={pronouncing}
            className="active:opacity-70"
          >
            <View className="flex-row items-center justify-center gap-2 bg-primary rounded-xl py-3">
              {pronouncing
                ? <ActivityIndicator color="#fff" size="small" />
                : <Volume2 size={18} color="#fff" />
              }
              <Text className="text-base font-semibold text-primary-foreground">
                {pronouncing ? 'Generating…' : 'Pronounce'}
              </Text>
            </View>
          </Pressable>
        </View>
      </View>
    </ScrollView>
  );
}
