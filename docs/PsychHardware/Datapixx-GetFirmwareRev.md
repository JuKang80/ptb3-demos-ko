# Datapixx('GetFirmwareRev') — Datapixx 펌웨어 리비전 조회

> 📘 원문 번역본: [Datapixx('GetFirmwareRev') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetFirmwareRev.md)

연결된 Datapixx 장치에 설치된 펌웨어 리비전을 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
firmwareRev = Datapixx('GetFirmwareRev');  % 설치된 펌웨어 리비전 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `firmwareRev` *(반환)* | Datapixx 펌웨어 리비전 | — |

## 주의할 점

- 특정 하위 기능(예: PROPixx T-Scope, GCD 등)의 지원 여부를 점검하거나 실험 환경 로그를 남길 때 `GetRamSize` 등과 함께 기록해 두면 유용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetFirmwareRev](https://psychtoolbox.org/docs/Datapixx-GetFirmwareRev) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('Open')](Datapixx-Open.md), [Datapixx('GetRamSize')](Datapixx-GetRamSize.md)</sub>
