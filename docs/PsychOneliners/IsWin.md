# IsWin — 현재 운영체제가 Windows인지 확인

> 📘 원문 번역본: [IsWin — 원문 충실 번역](../../docs-full-ko/PsychOneliners/IsWin.md)

현재 실행 환경의 운영체제가 Windows이면 `true`, 아니면 `false`를 반환합니다.

## 자주 쓰는 예시

```matlab
if IsWin
    disp('Windows 환경에서 실행 중입니다.');
end
isWin64 = IsWin(1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `is64` | `1`로 지정하면 Windows이면서 64비트 런타임일 때만 `true` 반환 | `0` |

## 주의할 점

- Windows 전용 장치 드라이버, 우선순위 설정, 경로·글꼴 분기를 작성할 때 `IsOSX`, `IsLinux`와 함께 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/IsWin](https://psychtoolbox.org/docs/IsWin) · 확인: 2026-12-26 · 관련: [IsOSX](IsOSX.md), [IsLinux](IsLinux.md), [IsOctave](IsOctave.md)</sub>
