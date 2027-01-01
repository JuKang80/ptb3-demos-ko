# AGENTS.md (ptb3-demos-ko)

> 전체 레포 공통 문서 원칙(SSOT): [JuKang80/wiki AGENTS.md](https://github.com/JuKang80/wiki/blob/main/AGENTS.md)

이 문서는 `ptb3-demos-ko` 저장소 고유의 번역 경계, 검증 명령, 문서 포맷 규칙만 정의합니다.

## 1. 번역 및 코드 보존 경계
- **원본 소스 위치**: `/Users/user/Documents/MATLAB/Psychtoolbox/PsychDemos/` 및 `PsychDocumentation/` (오픈소스 대상만 번역; `PsychContributed/` 등 비상업 전용·재배포 제한 컴포넌트는 제외).
- **폴더 구조 유지**: 공식 Psychtoolbox와 동일한 상대 경로(`PsychDemos/<파일명>.m`, `PsychDocumentation/<파일명>.m`, 하위 폴더 포함)에 저장합니다.
- **실행 코드 100% 무변경**: `%` 주석과 빈 줄을 제거한 실행 코드와 `%#ok<...>` 지시자가 원본과 완전히 일치(diff 0줄)해야만 커밋합니다.
- **라이선스·저작권 표기 유지**: 루트 [`License.txt`](License.txt)와 각 파일 상단의 원본 저자·이력(`Program History` / `HISTORY`)을 삭제하지 않습니다. 개별 파일 상단에 비상업 전용·재배포 금지 문구가 있으면 건너뜁니다.
- **주석 문체 및 용어**: 직역투를 피하고 MATLAB·PTB-3 초보자도 이해할 수 있는 자연스러운 한국어로 번역합니다. PTB-3 함수명·변수명·고유 기술 용어(`Flip`, `Screen`, `Texture`, `VBL`, `CLUT`, `Aperture`, `Alpha` 등)와 `%#ok<...>` 지시자는 원문 영어를 유지하거나 괄호로 병기합니다.

## 2. 검증 및 빌드 명령
```bash
# MATLAB 번역 무결성 검증 (로컬 PTB 설치 시 원본과 실행 코드 100% 일치 확인)
python3 scripts/verify_translation.py

# 공식 PTB 미설치 환경(CI 등) 자체 검증
python3 scripts/verify_translation.py --allow-missing-ptb

# docs/ 및 docs-full-ko/ HTTPS, 금지 면책 표기, 상대 링크 검증
python3 scripts/verify_docs.py

# 온톨로지 결정적 재생성 검증 (재생성 시 --check 제거)
python3 scripts/build_ontology.py --check
```

## 3. `docs/` · `docs-full-ko/` 한국어 문서 표준 포맷
- **제목 + 요약**: `# 함수명 — 쉬운 한 줄 별명` 아래 1~2줄 요약 (담백한 `~합니다` 능동·단문체 통일, `~에요` 및 번역투 금지).
- **`## 자주 쓰는 예시`**: 실제 문법 기반 MATLAB 코드 2~4줄.
- **`## 인자 한눈에 보기`**: `인자 | 뜻 | 생략 시` 3열 표로 핵심 매개변수 정리.
- **`## 주의할 점`**: 실무 필수 주의사항 1~3줄 (원문 오타 지적 `[역주]`와 `원문 미확인 사항` 검수 노이즈는 본문에 넣지 않음).
- **하단 출처 1줄**: `---` 구분선 아래 `<sub>출처: [psychtoolbox.org/docs/...](...) · 확인: YYYY-MM-DD · 관련: ...</sub>` 1줄로 마무리.
- **면책 표기 금지**: 방어적 AI 면책 표기(`실기 검증: 미검증`, `요약본(미검증)` 등)를 금지하며, 공식 원문 URL과 원저작자(Psychtoolbox-3 팀, MIT) 출처만 표기합니다.
- **쉬운 변수명 통일**: 예시 코드는 `window`, `windowRect`, `centerX`, `centerY`, `escKey`, `reactionTime` 등 쉬운 변수명을 사용합니다.
- **`docs-full-ko/` 전문 번역 트랙**: 원문 무생략 전문 번역 트랙도 동일하게 면책 표기를 금지하고 `docs/`와의 상호 링크를 유지합니다.

## 4. 문서 및 작업 추적 포인터
- `README.md`는 사람용 1페이지 안내서로 유지하며, 번역 추가 시 별도 목록 표를 갱신하지 않습니다.
- 일회성 진행 로그·태스크 마크다운 파일은 레포에 쌓지 않고 작업·버그 추적은 GitHub Issues를 사용합니다.
- 출처·라이선스·비복제 경계: [`ATTRIBUTION.md`](ATTRIBUTION.md)
- 온톨로지 스키마 및 산출물 안내: [`ontology/README.md`](ontology/README.md)
