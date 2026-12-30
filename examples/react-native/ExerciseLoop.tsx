import { useEffect } from 'react';
import { AccessibilityInfo, StyleProp, ViewStyle } from 'react-native';
import { useVideoPlayer, VideoSource, VideoView } from 'expo-video';

type Props = {
  source: VideoSource;
  label: string;
  active?: boolean;
  style?: StyleProp<ViewStyle>;
};

/** A silent, looping exercise animation with no playback controls. */
export function ExerciseLoop({ source, label, active = true, style }: Props) {
  const player = useVideoPlayer(source, (p) => {
    p.loop = true;
    p.muted = true;
    p.audioMixingMode = 'mixWithOthers';
    p.keepScreenOnWhilePlaying = false;
  });

  useEffect(() => {
    let mounted = true;
    AccessibilityInfo.isReduceMotionEnabled().then((reduced) => {
      if (!mounted) return;
      if (active && !reduced) player.play();
      else player.pause();
    });
    return () => {
      mounted = false;
    };
  }, [active, player]);

  return (
    <VideoView
      player={player}
      nativeControls={false}
      contentFit="contain"
      accessible
      accessibilityLabel={label}
      style={[{ aspectRatio: 1, backgroundColor: '#fff' }, style]}
    />
  );
}
