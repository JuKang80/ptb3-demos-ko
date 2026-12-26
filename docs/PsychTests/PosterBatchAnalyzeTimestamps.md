# PosterBatchAnalyzeTimestamps — Flip 타임스탬프 일괄 분석 (포스터용)

- 원문: https://psychtoolbox.org/docs/PosterBatchAnalyzeTimestamps
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문은 원문에 없어 미확인)

고정밀 Flip 타임스탬프가 든 타이밍 테스트 결과 파일(`Res_flipconfig_xxxx`)을 모두 훑어요. 타임스탬프는 포토다이오드 측정('p')이나 Datapixx 측정('d')에 기반한 것이에요. `measMethod`는 RTBox를 통한 포토다이오드 측정이면 'p', Datapixx 측정이면 'd'여야 해요.

맞는 결과 파일의 재귀 검색은 현재 작업 디렉터리에서 시작해 그 디렉터리를 포함해요. 각 파일을 훑으며 모은 원시 타임스탬프와 고정밀 타임스탬프를 큰 배열에 쌓고, 끝에서 합친 데이터셋을 분석해 Flip 자극 시작 시점 타임스탬프와 측정 타임스탬프 사이 편차의 평균·최대·최소를 구해요. 편차의 전체 범위와 평균으로부터의 표준편차(타임스탬프 변동성)도 계산해요. 원시 타임스탬프와 고정밀 타임스탬프 양쪽에 대해 하고, 최종 결과를 출력하며 개별 샘플 전체의 산점도를 보여 줘요.

이 스크립트는 Mario Kleiner의 ECVP-2010 포스터 "Visual stimulus timing precision in Psychtoolbox-3: Tests, pitfalls & solutions"의 "Stimulus timestamp precision" 결과 표 값을 계산하는 데 쓰였어요. 같은 데이터가 그의 박사 학위 논문의 대응 표에도 쓰여요.

원본 파일은 `Psychtoolbox/PsychTests/PosterBatchAnalyzeTimestamps.m`이에요.
