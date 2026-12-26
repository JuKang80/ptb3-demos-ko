# CedrusResponseBox('SetOutputLineLevels') — 출력 라인 상태 설정

- 원문: https://psychtoolbox.org/docs/CedrusResponseBox
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`CedrusResponseBox('SetOutputLineLevels', handle, outlevels)`

액세서리 커넥터 출력 라인을 `outlevels`에 지정한 상태로 설정해요. `outlevels`는 0과 1로 된 원소 8개짜리 벡터예요. 각 원소가 출력 핀 하나에 대응하고, 그 값이 해당 핀의 출력 수준을 정해요. 예를 들어 outlevel = [1,1,1,1,0,0,0,0]이면 번호가 가장 낮은 4개 라인(라인 0,1,2,3)이 '1' 즉 활성 상태가 되고, 번호가 가장 높은 4개 라인(라인 4,5,6,7)이 '0' 즉 비활성 상태가 돼요. 이는 XiD 명령 'ah'에 대응해요.

[역주] 원문 예시는 인자 이름 `outlevels`와 달리 `outlevel` 단수형으로 적혀 있어요. 또 원문은 이 프로토콜을 앞부분에서는 XID, 이 항목에서는 XiD로 표기해요.

이 명령은 커넥터가 `'GeneralPurpose'`로 설정됐을 때만 유효해요.
