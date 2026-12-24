# EyelinkInitDefaults — Eyelink 기본값·제어 코드 구조체 초기화

- 원문: https://psychtoolbox.org/docs/EyelinkInitDefaults
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
el = EyelinkInitDefaults([window])
```

Eyelink 기본값과 제어 코드 구조체를 초기화하고 합리적인 값으로 채워요. `window`는 선택 인자인 windowPtr이며, 지정하면 픽셀 좌표가 아이트래커로 전송돼요.

이 값들은 m 파일 버전의 dotrackersetup과 dodriftcorrect에서만 쓰인다고 해요.

[역주] 원문의 "are send"는 are sent의 문법 오류로 보여요. 구조체 필드 목록은 원문에 없어 미확인이에요.
