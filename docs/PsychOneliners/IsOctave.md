# IsOctave — 현재 실행 환경이 GNU/Octave인지 확인

> 📘 원문 번역본: [IsOctave — 원문 충실 번역](../../docs-full-ko/PsychOneliners/IsOctave.md)

현재 스크립트가 MATLAB이 아니라 GNU/Octave에서 실행 중이면 `true`, MATLAB이면 `false`를 반환합니다.

## 자주 쓰는 예시

```matlab
if IsOctave
    disp('GNU/Octave 환경에서 실행 중입니다.');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 추가 인자 없이 호출해 GNU/Octave 여부 논리값 반환 | — |

## 주의할 점

- 난수 초기화, 파일 입출력, 오디오·GUI 패키지 등 MATLAB과 GNU/Octave 간 문법·동작 차이를 분기할 때 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/IsOctave](https://psychtoolbox.org/docs/IsOctave) · 확인: 2026-12-26 · 관련: [IsOSX](IsOSX.md), [IsWin](IsWin.md), [IsLinux](IsLinux.md)</sub>
