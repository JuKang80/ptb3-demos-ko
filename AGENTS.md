# AGENTS.md (ptb3-demos-ko)

## 1. 번역 및 코드 보존 원칙
- **원본 소스 위치**: `/Users/user/Documents/MATLAB/Psychtoolbox/PsychDemos/` (오픈소스 `PsychDemos/`만 대상; `PsychContributed/` 등 비상업 전용 컴포넌트는 제외).
- **폴더 구조 유지**: 공식 Psychtoolbox와 동일한 상대 경로(`PsychDemos/<파일명>.m`, 하위 폴더 포함)에 저장한다.
- **실행 코드 100% 무변경 (필수 검증)**: 번역 전후 파일에서 `%` 주석과 빈 줄을 제거한 실행 코드가 **원본과 100% 일치(diff 0줄)** 해야만 커밋한다. 커밋 전 반드시 `python3 scripts/verify_translation.py` 실행이 0 failures로 통과해야 한다.
- **라이선스·저작권 표기 유지**: 루트 `License.txt`와 각 파일 상단의 원본 저자·이력(`Program History` / `HISTORY`)을 삭제하지 않는다. 개별 파일 상단에 비상업 전용·재배포 금지 등 제한 문구가 있으면 번역하지 않고 건너뛴다.
- **주석 스타일 & 전문용어 유지**: 직역투를 피하고 MATLAB·PTB-3 초보자도 바로 이해할 수 있는 자연스러운 한국어로 번역한다. 단, PTB-3 함수명·변수명·고유 기술 용어(`Flip`, `Screen`, `Texture`, `VBL`, `CLUT`, `Aperture`, `Alpha` 등)와 `%#ok<...>` 지시자는 원문 영어를 유지하거나 괄호로 병기한다. (발표 대본이나 불필요한 장식 문구 금지)

## 2. 문서 및 작업 추적 원칙
- 번역이 추가될 때마다 `README.md`의 번역 완료 목록 표를 함께 갱신한다.
- 일회성 진행 로그·태스크 마크다운 파일은 레포 안에 쌓지 않고, 작업·버그·이슈 추적은 **GitHub Issues**를 사용한다.
