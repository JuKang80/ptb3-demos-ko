# PsychComputeSHA — 문자열의 SHA 해시 계산

> 📘 원문 번역본: [PsychComputeSHA — 원문 충실 번역](../../docs-full-ko/PsychBasic/PsychComputeSHA.md)

입력 문자열의 SHA 해시 값을 계산해 문자열로 반환합니다. 기본 알고리즘은 SHA-256이며 SHA-1부터 SHA-512까지 선택할 수 있습니다.

## 자주 쓰는 예시

```matlab
sha256Hash = PsychComputeSHA('experiment-session-01');
sha512Hash = PsychComputeSHA('experiment-session-01', '512');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `msg` | SHA 해시를 계산할 대상 문자열 | 필수 |
| `shaId` | SHA 알고리즘 지정 문자열 (`'1'`, `'224'`, `'256'`, `'384'`, `'512'`) | `'256'` (SHA-256) |

## 주의할 점

- GNU Octave에서는 내장 `hash()` 함수를 우선 사용하며, MATLAB이나 구버전 Octave에서는 Java `MessageDigest` 클래스로 폴백(fallback)해 계산하므로 내장 `hash()`보다 다소 느릴 수 있습니다.
- MATLAB과 GNU Octave 모두에서 공통 지원하는 `shaId`는 `'1'`, `'224'`, `'256'`, `'384'`, `'512'` 5가지입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychComputeSHA](https://psychtoolbox.org/docs/PsychComputeSHA) · 확인: 2026-12-26 · 관련: 없음</sub>
