# Eyelink('EyeAvailable') — 추적 중인 눈 데이터 확인

> 📘 원문 번역본: [Eyelink('EyeAvailable') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-EyeAvailable.md)

현재 기록 중인 EyeLink 데이터에서 어느 눈(왼쪽·오른쪽·양안)의 시선 데이터를 사용할 수 있는지 확인합니다.

## 자주 쓰는 예시

```matlab
eyeUsed = Eyelink('EyeAvailable');   % 0=LEFT_EYE, 1=RIGHT_EYE, 2=BINOCULAR, -1=없음
if eyeUsed == el.BINOCULAR
    eyeUsed = el.LEFT_EYE;           % 양안 기록 시 기준 눈 선택
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `eyeused` *(반환)* | 사용 가능한 눈 코드(`0`=`LEFT_EYE`, `1`=`RIGHT_EYE`, `2`=`BINOCULAR`, `-1`=사용 불가) | — |

## 주의할 점

- 반환값은 기록 시작 후 `STARTSAMPLES` 이벤트를 읽은 뒤부터 유효하므로, 기록 직후 루프에서 `eyeUsed == -1`이 아닐 때까지 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-EyeAvailable](https://psychtoolbox.org/docs/Eyelink-EyeAvailable) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('StartRecording')](Eyelink-StartRecording.md), [EyelinkInitDefaults](EyelinkInitDefaults.md)</sub>
