# Eyelink('Command') — 트래커로 링크 명령 전송

> 📘 원문 번역본: [Eyelink('Command') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-Command.md)

`printf()` 형식 문자열로 EyeLink 트래커에 설정·제어용 링크 명령을 전송하고 실행 결과를 받습니다.

## 자주 쓰는 예시

```matlab
status = Eyelink('Command', 'screen_pixel_coords = 0 0 %d %d', windowRect(3)-1, windowRect(4)-1);
Eyelink('Command', 'calibration_type = HV9');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `formatstring` | `printf()` 스타일의 트래커 명령 서식 문자열 | 필수 |
| `...` | 서식 문자열에 대입할 추가 인자(문자 `char`와 정수 `int`만 허용) | 없음 |
| `status` *(반환)* | 명령 실행 결과 코드(선택 반환값) | — |

## 주의할 점

- 서식 인자로는 문자(chars)와 정수(ints)만 허용되며, 트래커가 명령을 마칠 때까지 최대 `500ms` 동안 대기합니다.
- EDF 파일에 이벤트 마커를 기록할 때는 `Eyelink('Message')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-Command](https://psychtoolbox.org/docs/Eyelink-Command) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('Message')](Eyelink-Message.md), [Eyelink('ReadFromTracker')](Eyelink-ReadFromTracker.md)</sub>
