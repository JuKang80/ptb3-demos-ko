# Eyelink('SetAddress') — 트래커 컴퓨터 IP 주소 설정

> 📘 원문 번역본: [Eyelink('SetAddress') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-SetAddress.md)

연결할 EyeLink Host PC의 IP 주소를 기본값 외의 주소로 지정합니다.

## 자주 쓰는 예시

```matlab
status = Eyelink('SetAddress', '100.1.1.1');
if status ~= 0
    error('EyeLink IP 주소 설정 실패');
end
Eyelink('Initialize');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ipaddress` | EyeLink 트래커 컴퓨터의 IP 주소 문자열 | 필수 |
| `status` *(반환)* | 설정 결과(`0`=성공, `-1`=오류, 선택 반환값) | — |

## 주의할 점

- 반드시 `Eyelink('Initialize')` 또는 `EyelinkInit`으로 트래커 연결을 열기 전에 호출해야 적용됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-SetAddress](https://psychtoolbox.org/docs/Eyelink-SetAddress) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('Initialize')](Eyelink-Initialize.md), [EyelinkInit](EyelinkInit.md)</sub>
