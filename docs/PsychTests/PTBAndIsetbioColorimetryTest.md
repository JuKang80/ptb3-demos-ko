# PTBAndIsetbioColorimetryTest — PTB와 isetbio 색채 계산 비교 테스트

- 원문: https://psychtoolbox.org/docs/PTBAndIsetbioColorimetryTest
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (핵심 설명·실행 요구사항·변경 이력 요약 재구성)

`PTBAndIsetbioColorimetryTest`

Psychtoolbox(PTB)와 `isetbio`(Wandell 연구팀 개발)의 다양한 색채 계산(colorimetric) 함수 결과를 서로 비교·검증하는 테스트 스크립트예요. `isetbio`는 PTB에 구현된 여러 색채 계산 루틴을 독자적으로 구현하고 있으며, 자세한 정보는 https://github.com/isetbio/isetbio/wiki 와 저장소 https://github.com/isetbio/isetbio.git 에서 확인할 수 있어요. 단, Brainard와 Wandell은 완전히 독립적인 출처가 아니라는 점을 원문이 짚어요.

이 비교 테스트를 실행하려면 MATLAB 경로(`path`)에 `isetbio`가 포함돼 있어야 해요. 상용 `iset`이 경로에 있어도 동작한다고 안내해요. 각 점검 항목은 한 번에 하나씩 확인할 수 있도록 코드 셀(cell) 단위로 묶여 있어요.

### 주요 변경 이력
- `2010`: 최초 작성(dhb) 및 ISET-4.0 rev. 351 검증(baw)
- `2013`: 상용 `iset` 대신 `vset` 및 후속작 `isetbio`에 맞춰 갱신(dhb)
- `2014`: MATLAB R2014b 기본 `xyz2lab`과의 동작 차이를 피하기 위해 `isetbio`의 `xyz2lab` 호출 주변에 `cd` 처리 추가(dhb, ncp)
- `2021`: 이름 변경된 `ieXYZ2LAB()`·`ieLAB2XYZ()`에 맞춰 수정(mk)

파일 위치는 `Psychtoolbox/PsychTests/PTBAndIsetbioColorimetryTest.m`이에요.

[역주] 공식 `PsychTests` 목록 페이지에는 `PBTAndIsetbioColorimetryTest`로 오타 링크(HTTP 404)가 걸려 있으나, 실제 공식 문서는 `PTBAndIsetbioColorimetryTest`(HTTP 200)예요.
