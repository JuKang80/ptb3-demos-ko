# MeasXYZ — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MeasXYZ
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MeasXYZ — 색 측정기로 XYZ 삼자극값 측정](../../docs/PsychHardware/MeasXYZ.md)

---

##### > Psychtoolbox > PsychHardware

```matlab
[XYZ, qual] = MeasXYZ([meterType=1])
```

XYZ 삼자극 좌표(tristimulus coordinates)를 측정합니다. 휘도(luminance) 단위는 cd/m^2입니다.

- `meterType` 1: PR650 (기본값)
- `meterType` 2: CVI (`CVIToolbox` 필요) — 아직 구현되지 않음!
- `meterType` 3: CRS Colorimeter
- `meterType` 4: PR655
- `meterType` 5: PR670
- `meterType` 6: PR705 — 아직 구현되지 않음!
- `meterType` 7: CRS `ColorCal2`

`XYZ`에 XYZ 삼자극 좌표를 반환합니다.

`qual`에 품질 코드(quality code)를 반환합니다. `0`은 정상(Ok)입니다. 그 외의 숫자는 문제가 있음을 뜻하며, 예를 들어 PR-xxx 계열과 같은 일부 장치에서 `-8`은 "저조도(low light)", 즉 정밀도가 불충분함을 의미합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/MeasXYZ.m` ([GitHub 최신 버전](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychHardware/MeasXYZ.m) | [변경 이력](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychHardware/MeasXYZ.m))
