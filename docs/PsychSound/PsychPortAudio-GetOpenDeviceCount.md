# PsychPortAudio('GetOpenDeviceCount') — 열린 오디오 장치 수 조회

> 📘 원문 번역본: [PsychPortAudio('GetOpenDeviceCount') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-GetOpenDeviceCount.md)

현재 열려 있는 `PsychPortAudio` 오디오 장치의 개수를 반환합니다.

## 자주 쓰는 예시

```matlab
openCount = PsychPortAudio('GetOpenDeviceCount');
if openCount == 0
    PsychPortAudio('EngineTunables', [], [], [], 0); % 유휴 상태 확인 후 저수준 설정 변경
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 입력 인자 없이 호출하며 현재 열려 있는 오디오 장치 수(`count`)를 반환 | — |

## 주의할 점

- `EngineTunables`처럼 드라이버가 유휴 상태일 때만 호출해야 하는 설정 변경 전이나 실험 종료 정리 확인에 활용할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-GetOpenDeviceCount](https://psychtoolbox.org/docs/PsychPortAudio-GetOpenDeviceCount) · 확인: 2026-12-23 · 관련: [Open](PsychPortAudio-Open.md), [Close](PsychPortAudio-Close.md), [GetDevices](PsychPortAudio-GetDevices.md)</sub>
