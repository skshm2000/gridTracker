import { SafeAreaView } from 'react-native-safe-area-context';
import { Text, View } from "react-native";

export default function Index() {
  return (
    <SafeAreaView style={{ flex: 1 }} edges={['top']}>
        <View>
        <Text>Hello World</Text>
        </View>
    </SafeAreaView>
  );
}