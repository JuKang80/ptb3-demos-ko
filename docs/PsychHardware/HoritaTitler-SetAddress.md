# HoritaTitler('SetAddress') — 제어 대상 HORITA 장치 주소 변경

데이지체인(daisy-chain)으로 연결된 여러 HORITA 자막기 중 이후 명령을 전달할 대상 장치의 주소를 선택합니다.

## 자주 쓰는 예시

```matlab
HoritaTitler('SetAddress', '02');   % 02번 장치 선택
HoritaTitler('SetAddress', '00');   % 연결된 모든 장치에 동시 브로드캐스트
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `HORITAaddress` | 2자리 장치 주소 문자열(`'00'`~`'99'`, 기본 장치 주소 `'02'`) | 필수 |

## 주의할 점

- 특수 주소 `'00'`을 지정하면 데이지체인으로 연결된 모든 HORITA 장치에 브로드캐스트되어 이후 명령이 모든 장치에서 동시에 실행됩니다.

---
<sub>출처: [psychtoolbox.org/docs/HoritaTitler](https://psychtoolbox.org/docs/HoritaTitler) · 확인: 2026-12-25 · 관련: [HoritaTitler](HoritaTitler.md), [HoritaTitler('Open')](HoritaTitler-Open.md)</sub>
