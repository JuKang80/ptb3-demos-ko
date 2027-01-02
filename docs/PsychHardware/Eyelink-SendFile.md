# Eyelink('SendFile') — 디스플레이 PC에서 트래커로 파일 전송

> 📘 원문 번역본: [Eyelink('SendFile') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-SendFile.md)

Display PC의 로컬 파일(이미지·동영상 등)을 Host PC(아이트래커)로 업로드합니다.

## 자주 쓰는 예시

```matlab
status = Eyelink('SendFile', 'target.bmp', 'target.bmp', 0);
if status < 0
    error('트래커 파일 전송 실패 (코드 %d)', status);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `src` | 확장자를 포함한 로컬 원본 파일 경로 | 필수 |
| `dest` | 확장자를 포함한 트래커 대상 파일 이름 또는 디렉터리 경로 | 필수 |
| `dest_is_path` | `0`이 아니면 `dest`를 디렉터리 경로로 보고 원본 파일 이름을 뒤에 붙임 | 필수 |
| `status` *(반환)* | 성공 시 전송된 파일 크기(바이트), 실패 시 음수 오류 코드(선택 반환값) | — |

## 주의할 점

- 오류 코드는 `-1`(ftpd 연결 실패), `-2`(파일 열기 실패), `-4`(ftpd 응답 없음), `-5`(전송 크기 불일치)로 구분됩니다.
- Host PC 화면에 백드롭 이미지를 직접 올릴 때는 `Eyelink('ImageTransfer')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-SendFile](https://psychtoolbox.org/docs/Eyelink-SendFile) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('ReceiveFile')](Eyelink-ReceiveFile.md), [Eyelink('ImageTransfer')](Eyelink-ImageTransfer.md)</sub>
