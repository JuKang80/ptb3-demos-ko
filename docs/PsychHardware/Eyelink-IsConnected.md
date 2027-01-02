# Eyelink('IsConnected') — Eyelink 연결 상태 확인

> 📘 원문 번역본: [Eyelink('IsConnected') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-IsConnected.md)

현재 EyeLink 트래커와의 연결 상태(일반·더미·브로드캐스트·미연결)를 정수 코드로 확인합니다.

## 자주 쓰는 예시

```matlab
status = Eyelink('IsConnected');
if status == 0
    error('EyeLink가 연결되어 있지 않습니다.');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `status` *(반환)* | 연결 상태(`1`=일반 연결, `-1`=더미 연결, `2`=브로드캐스트 연결, `0`=미연결) | — |

## 주의할 점

- 더미 모드(`-1`)도 `status ~= 0`이므로 실제 하드웨어 연결만 판별하려면 `status == 1`로 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-IsConnected](https://psychtoolbox.org/docs/Eyelink-IsConnected) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('Initialize')](Eyelink-Initialize.md), [Eyelink('InitializeDummy')](Eyelink-InitializeDummy.md)</sub>
