# Screen('AddAudioBufferToMovie') — 동영상에 오디오 샘플 추가

> 📘 원문 번역본: [Screen('AddAudioBufferToMovie') — 원문 충실 번역](../../docs-full-ko/Screen/AddAudioBufferToMovie.md)

오디오 샘플 행렬을 동영상 `moviePtr`의 오디오 트랙에 이어 붙입니다. 전달한 버퍼는 동영상의 사운드 형식으로 변환된 뒤 기존 오디오 샘플 뒤에 추가합니다.

## 자주 쓰는 예시

```matlab
% 2채널 스테레오, 48000샘플 버퍼(-1.0 ~ +1.0 범위의 double 행렬)
audioBuffer = zeros(2, 48000);
Screen('AddAudioBufferToMovie', moviePtr, audioBuffer);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `moviePtr` | 오디오를 추가할 동영상 핸들 (`Screen('CreateMovie')`로 생성) | 생략 불가 |
| `audioBuffer` | `numChannels`행 × `numSamples`열 크기의 `double` 행렬 (행: 채널, 열: `-1.0`~`+1.0` 샘플) | 생략 불가 |

## 주의할 점

- `Screen('CreateMovie')` 호출 시 옵션 문자열에 `AddAudioTrack` 키워드를 넣거나, `gst-launch` 파이프라인 요소에 `name=ptbaudioappsrc`를 반드시 지정해야 합니다. 그렇지 않으면 호출이 실패합니다.
- `audioBuffer`는 `double` 행렬이어야 하며 모든 샘플 값이 `-1.0`~`+1.0` 범위 안에 있어야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-AddAudioBufferToMovie](https://psychtoolbox.org/docs/Screen-AddAudioBufferToMovie) · 확인: 2026-12-25 · 관련: [CreateMovie](CreateMovie.md), [AddFrameToMovie](AddFrameToMovie.md), [FinalizeMovie](FinalizeMovie.md), [CloseMovie](CloseMovie.md)</sub>
