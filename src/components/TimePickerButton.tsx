import { Feather } from '@expo/vector-icons';
import DateTimePicker, {
  type DateTimePickerEvent,
} from '@react-native-community/datetimepicker';
import { useState } from 'react';
import {
  Modal,
  Platform,
  Pressable,
  StyleSheet,
  Text,
  View,
} from 'react-native';
import { BlurView } from 'expo-blur';
import { LinearGradient } from 'expo-linear-gradient';

interface TimePickerButtonProps {
  value: Date | null;
  onChange: (date: Date | null) => void;
  placeholder?: string;
  accentColor?: string;
}

export function TimePickerButton({
  value,
  onChange,
  placeholder = 'Pilih jam kejadian...',
  accentColor = '#2563EB',
}: TimePickerButtonProps) {
  const [showPicker, setShowPicker] = useState(false);

  const formatted = value
    ? `${String(value.getHours()).padStart(2, '0')}:${String(value.getMinutes()).padStart(2, '0')}`
    : null;

  const handleChange = (_event: DateTimePickerEvent, selected?: Date) => {
    if (Platform.OS === 'android') {
      setShowPicker(false);
      if (_event.type === 'dismissed') return;
    }
    if (selected) onChange(selected);
  };

  const openPicker = () => setShowPicker(true);

  return (
    <>
      <Pressable onPress={openPicker} accessibilityRole="button">
        {({ pressed }) => (
          <BlurView
            intensity={45}
            tint="light"
            style={[
              styles.container,
              pressed && { opacity: 0.85 },
            ]}
          >
            <LinearGradient
              colors={[
                'rgba(255,255,255,0.88)',
                'rgba(255,255,255,0.18)',
                'transparent',
              ]}
              start={{ x: 0, y: 0 }}
              end={{ x: 1, y: 1 }}
              style={StyleSheet.absoluteFillObject}
              pointerEvents="none"
            />
            <Feather
              name={value ? 'clock' : 'clock'}
              size={16}
              color={value ? accentColor : '#64748B'}
            />
            <Text
              style={[
                styles.text,
                !value && styles.placeholder,
                value && { color: accentColor },
              ]}
              numberOfLines={1}
            >
              {formatted ?? placeholder}
            </Text>
            {value ? (
              <Pressable
                onPress={(e) => {
                  e.stopPropagation();
                  onChange(null);
                }}
                hitSlop={8}
                accessibilityRole="button"
                accessibilityLabel="Hapus jam kejadian"
              >
                {({ pressed: xPressed }) => (
                  <View style={[styles.clearBtn, xPressed && { opacity: 0.6 }]}>
                    <Feather name="x" size={14} color="#94A3B8" />
                  </View>
                )}
              </Pressable>
            ) : null}
          </BlurView>
        )}
      </Pressable>

      {showPicker ? (
        Platform.OS === 'ios' ? (
          <Modal
            transparent
            animationType="slide"
            visible={showPicker}
            onRequestClose={() => setShowPicker(false)}
          >
            <Pressable
              style={styles.iosBackdrop}
              onPress={() => setShowPicker(false)}
            >
              <View />
            </Pressable>
            <View style={styles.iosSheet}>
              <View style={styles.iosHeader}>
                <Pressable onPress={() => setShowPicker(false)}>
                  {({ pressed }) => (
                    <Text
                      style={[
                        styles.iosBtn,
                        pressed && { opacity: 0.6 },
                      ]}
                    >
                      Batal
                    </Text>
                  )}
                </Pressable>
                <Pressable
                  onPress={() => {
                    if (!value) onChange(new Date());
                    setShowPicker(false);
                  }}
                >
                  {({ pressed }) => (
                    <Text
                      style={[
                        styles.iosBtn,
                        styles.iosDone,
                        pressed && { opacity: 0.6 },
                      ]}
                    >
                      Selesai
                    </Text>
                  )}
                </Pressable>
              </View>
              <DateTimePicker
                value={value ?? new Date()}
                mode="time"
                is24Hour
                display="spinner"
                onChange={handleChange}
                themeVariant="light"
              />
            </View>
          </Modal>
        ) : (
          <DateTimePicker
            value={value ?? new Date()}
            mode="time"
            is24Hour
            display="default"
            onChange={handleChange}
          />
        )
      ) : null}
    </>
  );
}

const styles = StyleSheet.create({
  container: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: 'rgba(255,255,255,0.42)',
    borderWidth: 1.5,
    borderColor: 'rgba(255,255,255,0.76)',
    borderRadius: 20,
    paddingHorizontal: 14,
    paddingVertical: 12,
    marginBottom: 20,
    gap: 10,
    minHeight: 50,
    overflow: 'hidden',
  },
  text: {
    flex: 1,
    fontSize: 14,
    fontWeight: '600',
  },
  placeholder: {
    color: '#64748B',
  },
  clearBtn: {
    width: 24,
    height: 24,
    borderRadius: 12,
    backgroundColor: 'rgba(148,163,184,0.15)',
    alignItems: 'center',
    justifyContent: 'center',
  },
  iosBackdrop: {
    flex: 1,
    backgroundColor: 'rgba(0,0,0,0.35)',
  },
  iosSheet: {
    backgroundColor: '#FFFFFF',
    borderTopLeftRadius: 20,
    borderTopRightRadius: 20,
    paddingBottom: 34,
  },
  iosHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    paddingHorizontal: 20,
    paddingTop: 14,
    paddingBottom: 8,
    borderBottomWidth: 0.5,
    borderBottomColor: '#E2E8F0',
  },
  iosBtn: {
    fontSize: 16,
    fontWeight: '600',
    color: '#64748B',
    paddingVertical: 4,
    paddingHorizontal: 4,
  },
  iosDone: {
    color: '#2563EB',
    fontWeight: '700',
  },
});
