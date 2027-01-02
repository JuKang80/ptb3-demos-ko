# Datapixx('EnableVideoStereoBlueline') — 스테레오 블루라인 코드 해석 켜기

> 📘 원문 번역본: [Datapixx('EnableVideoStereoBlueline') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnableVideoStereoBlueline.md)

비디오 프레임의 맨 아래 래스터 줄을 VESA 3D 왼쪽·오른쪽 눈 동기화 블루라인 코드로 해석하도록 켜는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnableVideoStereoBlueline');  % 하단 래스터 줄 블루라인 코드 해석 켜기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnableVideoStereoBlueline'`만 전달 | — |

## 주의할 점

- 맨 아래 줄의 왼쪽 1/4이 파란색 또는 흰색이고 나머지가 검은색이면 왼쪽 눈 프레임으로, 왼쪽 3/4이 파란색 또는 흰색이고 나머지가 검은색이면 오른쪽 눈 프레임으로 해석합니다.
- VESA 3D 고글 출력 파형은 `SetVideoStereoVesaWaveform`으로 설정하며, 데모는 `ImagingStereoDemo(1, 1)`을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnableVideoStereoBlueline](https://psychtoolbox.org/docs/Datapixx-EnableVideoStereoBlueline) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisableVideoStereoBlueline')](Datapixx-DisableVideoStereoBlueline.md), [Datapixx('SetVideoStereoVesaWaveform')](Datapixx-SetVideoStereoVesaWaveform.md), [Datapixx('GetVideoStatus')](Datapixx-GetVideoStatus.md)</sub>
