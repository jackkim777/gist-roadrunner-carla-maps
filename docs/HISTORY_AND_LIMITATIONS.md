# 모델링 이력과 한계

## 제작 목적

GIST 교내 도로 구조를 RoadRunner에서 재구성하고, CARLA 기반 자율주행 연구 환경으로 변환할 수 있는지 확인하기 위해 제작하였다.

## 초기 장면

초기 장면에는 다음 요소가 포함되었다.

- 교내 도로와 교차로
- 차선과 보도
- 건물
- 수목 및 식생
- 기타 주변 환경 asset

## CARLA 변환 문제

장면의 크기와 mesh 복잡도가 증가하면서 CARLA import 과정에서 반복적으로 오류가 발생하거나 일부 asset이 정상적으로 변환되지 않았다. 이 문제를 줄이기 위해 건물과 수목 등 주행에 직접 필요하지 않은 대형 asset 대부분을 제거하였다.

단순화 후 CARLA에서 제한적으로 불러올 수 있었으나 다음 문제가 남았다.

- RoadRunner 원본과 CARLA 결과의 외형 차이
- 재질과 환경 asset 누락
- source 장면과 export 파일의 revision 불일치
- 완성된 CARLA `.umap/.uasset` package가 현재 보존되어 있지 않음

## 연구 활용 범위

GIST_MAP은 맵 제작과 변환 파이프라인을 검토하는 데 사용하였다. RoadRunner 원본과 CARLA 결과의 시각적 차이가 커서 모델 학습 데이터 생성에는 사용하지 않았다.

따라서 이 자료를 다음과 같이 해석하면 안 된다.

- RoadRunner 장면의 완전한 CARLA digital twin
- 학습 성능이 검증된 데이터 수집 맵
- 모든 RoadRunner asset이 포함된 독립 실행 package

본 자료의 적절한 용도는 도로 모델링 원본 보존, OpenDRIVE 분석, CARLA custom-map import 재현 및 후속 개선이다.

## GIST 후문 실패 구간

GIST 전체 맵과 별도로, 실차 자율주행에서 실패가 관찰된 후문 도로 구조를 짧은 통제 시나리오로 재구성하였다. 이 맵은 과거 내부적으로 `Failure_case_03`이라는 이름으로 관리되었으나 실제 공개 맵은 하나이므로 저장소에서는 `GIST_REAR_GATE`로 명명한다.

GIST 후문 맵은 다음 목적으로 사용하였다.

- 특정 좌회전 및 차로 복귀 상황의 반복 평가
- CARLA closed-loop 주행
- RGB 기반 데이터 수집
- RoadGlyph 모델의 제한적 fine-tuning 실험
- HLC 전환 시점의 영향 분석

CARLA asset 내부 이름은 기존 Unreal reference 호환성을 위해 변경하지 않았다.

