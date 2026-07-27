// Entry utama Cari.In.
// GestureHandlerRootView wajib di paling luar (Drawer dari React Navigation v7
// pakai gesture-handler). AuthProvider menyediakan state otentikasi global.

import './global.css';
import { StatusBar } from 'expo-status-bar';
import { LogBox } from 'react-native';
import { GestureHandlerRootView } from 'react-native-gesture-handler';
import { SafeAreaProvider } from 'react-native-safe-area-context';

import { ErrorBoundary } from '@/components/ErrorBoundary';
import { AuthProvider } from '@/context/AuthContext';
import { NotifProvider } from '@/context/NotifContext';
import RootNavigator from '@/navigation';

// Supabase GoTrueClient mencatat invalid refresh token via console.error
// saat session lama sudah dicabut atau database Auth di-restore. Session
// dibersihkan secara internal dan user diarahkan kembali ke login oleh
// AuthProvider — LogBox ini hanya noise yang menakutkan pengguna.
LogBox.ignoreLogs(['Invalid Refresh Token']);

export default function App() {
  return (
    <GestureHandlerRootView style={{ flex: 1 }}>
      <ErrorBoundary>
        <SafeAreaProvider>
          <AuthProvider>
            <NotifProvider>
              <RootNavigator />
              <StatusBar style="dark" />
            </NotifProvider>
          </AuthProvider>
        </SafeAreaProvider>
      </ErrorBoundary>
    </GestureHandlerRootView>
  );
}
