# Datapixx('DisableVideoStereoBlueline') — 스테레오 블루라인 해석 끄기

> 📘 원문 번역본: [Datapixx('DisableVideoStereoBlueline') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisableVideoStereoBlueline.md)

화면 맨 아래 래스터 줄의 블루라인 신호를 VESA 3D 좌·우안 코드로 해석하는 기능을 끄고, VESA 3D 출력이 비디오 내용에 의존하지 않게 하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisableVideoStereoBlueline');  % 블루라인 기반 VESA 3D 눈 코드 해석 끄기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisableVideoStereoBlueline'`만 전달 | — |

## 주의할 점

- 스테레오 3D 실험이 끝난 뒤 일반 디스플레이 출력으로 되돌릴 때 호출하고 `RegWrRd`로 반영합니다.
- 블루라인 기반 스테레오 설정 예제는 `EnableVideoStereoBlueline` 문서와 `ImagingStereoDemo.m`을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisableVideoStereoBlueline](https://psychtoolbox.org/docs/Datapixx-DisableVideoStereoBlueline) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableVideoStereoBlueline')](Datapixx-EnableVideoStereoBlueline.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
