export const AUDIO_EXTENSIONS = ['.wav', '.mp3', '.m4a', '.aac', '.flac', '.ogg', '.opus', '.webm'];
export const VIDEO_EXTENSIONS = ['.mp4', '.m4v', '.mov', '.mkv', '.avi', '.wmv', '.mpeg', '.mpg', '.3gp'];
export const SUPPORTED_MEDIA_EXTENSIONS = [...AUDIO_EXTENSIONS, ...VIDEO_EXTENSIONS];

export function isSupportedAudioFile(fileName: string): boolean {
  return AUDIO_EXTENSIONS.includes(fileName.toLowerCase().substring(fileName.lastIndexOf('.')) || '');
}

export function isSupportedMediaFile(fileName: string): boolean {
  return SUPPORTED_MEDIA_EXTENSIONS.includes(fileName.toLowerCase().substring(fileName.lastIndexOf('.')) || '');
}

export function formatAudioDuration(durationSeconds?: number): string {
  if (!Number.isFinite(durationSeconds) || durationSeconds === undefined || durationSeconds < 0) {
    return 'Duração indisponível';
  }
  const totalSeconds = Math.floor(durationSeconds);
  const hours = Math.floor(totalSeconds / 3600);
  const minutes = Math.floor((totalSeconds % 3600) / 60);
  const seconds = totalSeconds % 60;
  return hours > 0
    ? `${hours}:${String(minutes).padStart(2, '0')}:${String(seconds).padStart(2, '0')}`
    : `${minutes}:${String(seconds).padStart(2, '0')}`;
}
