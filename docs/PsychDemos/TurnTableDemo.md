# TurnTableDemo — 가상 턴테이블 DJ 데모

> 📘 원문 번역본: [TurnTableDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/TurnTableDemo.md)

마우스·터치스크린·다이얼 장치로 오디오를 스크래치하고 키보드 효과 키로 샘플 루프를 트리거하는 가상 DJ 턴테이블 데모입니다.

## 자주 쓰는 예시

```matlab
TurnTableDemo;                                            % 기본 설정과 Music/ 샘플 루프로 실행
TurnTableDemo('track.wav', {'loop1.wav', 'loop2.wav'});   % 턴테이블 오디오와 샘플 루프 목록 직접 지정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `wavfilename` | 가상 턴테이블에서 재생할 `.wav` 오디오 파일 경로 | 기본 오디오 사용 |
| `wavfilenames` | 키보드 효과 키에 매핑할 샘플 루프 `.wav` 파일명 셀 배열 | 홈 디렉터리 `Music/` 하위 폴더 샘플 |

## 주의할 점

- 주요 키 조작: `ESC` 종료, `Space` 음소거/해제, 왼쪽 `Shift` 누르는 동안 일시 음소거, `r` 회전/선형 스크래치 제어 전환. 일반 키는 샘플 루프 1회 재생, 일반 키 + 왼쪽 `Alt`는 연속 반복 재생, 일반 키 + 오른쪽 `Shift`는 반복 재생 정지입니다.
- 턴테이블 영역 안에서 마우스 클릭·터치 태블릿·터치스크린으로 직접 스크래치할 수 있으며, 조작하지 않으면 턴테이블이 자동으로 회전합니다.
- Griffin PowerMate 노브나 호환 다이얼 입력 장치가 연결되어 있으면 물리 다이얼로 가상 턴테이블을 돌려 더 정밀하게 스크래치할 수 있습니다. 파일 위치는 `Psychtoolbox/PsychDemos/TurnTableDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/TurnTableDemo](https://psychtoolbox.org/docs/TurnTableDemo) · 확인: 2026-12-26 · 관련: [PsychPortAudio](../PsychSound/PsychPortAudio.md), [BasicSoundOutputDemo](BasicSoundOutputDemo.md)</sub>
