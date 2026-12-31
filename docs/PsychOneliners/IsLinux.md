# IsLinux — 현재 운영체제가 Linux인지 확인

> 📘 원문 번역본: [IsLinux — 원문 충실 번역](../../docs-full-ko/PsychOneliners/IsLinux.md)

현재 실행 환경의 운영체제가 Linux이면 `true`, 아니면 `false`를 반환합니다.

## 자주 쓰는 예시

```matlab
if IsLinux
    disp('Linux 환경에서 실행 중입니다.');
end
isLinux64 = IsLinux(1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `is64` | `1`로 지정하면 Linux이면서 64비트 런타임일 때만 `true` 반환 | `0` |

## 주의할 점

- Linux 전용 X-Screen 번호, 장치 권한, 실시간 스케줄링 설정 등을 OS별로 분기할 때 `IsOSX`, `IsWin`과 함께 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/IsLinux](https://psychtoolbox.org/docs/IsLinux) · 확인: 2026-12-26 · 관련: [IsOSX](IsOSX.md), [IsWin](IsWin.md), [IsOctave](IsOctave.md)</sub>
