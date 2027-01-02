# PsychPhotodiode('Open') — 녹음용 오디오 장치 열기

포토다이오드가 연결된 사운드카드 오디오 입력 장치를 녹음용으로 열고 핸들을 반환합니다.

## 자주 쓰는 예시

```matlab
pdiode = PsychPhotodiode('Open');
pdiode = PsychPhotodiode('Open', deviceIndex, 48000, 1);   % 왼쪽 채널만 48 kHz로 녹음
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 녹음할 오디오 입력 장치 인덱스 | 기본 오디오 입력 장치 |
| `sampleRate` | 오디오 샘플링 주파수(Hz) | 장치 기본 샘플링 주파수 |
| `lrMode` | 입력 채널 모드(`0`=모노 좌우 합, `1`=왼쪽 채널만, `2`=오른쪽 채널만, `3`=좌우 채널 평균) | 기본 채널 모드 |
| `pdiode` *(반환)* | 후속 `PsychPhotodiode` 명령에 전달할 장치 핸들 | — |

## 주의할 점

- 내부적으로 `PsychPortAudio`를 사용해 포토다이오드 신호를 녹음하며, 사용을 마친 뒤에는 `PsychPhotodiode('Close', pdiode)`로 닫아야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPhotodiode](https://psychtoolbox.org/docs/PsychPhotodiode) · 확인: 2026-12-25 · 관련: [PsychPhotodiode](PsychPhotodiode.md), [PsychPhotodiode('Close')](PsychPhotodiode-Close.md), [PsychPhotodiode('Start')](PsychPhotodiode-Start.md), [PsychPortAudio](../PsychSound/PsychPortAudio.md)</sub>
