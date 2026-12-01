# GIST RoadRunner–CARLA Map Resources

이 저장소는 GIST 교내 도로를 RoadRunner에서 모델링하고 CARLA에서 활용하기 위해 생성한 장면 원본, export snapshot 및 재현 문서를 정리한 연구용 자료이다.

현재 공개 범위에는 GIST 전체 도로 모델인 `GIST_MAP`과 실차 자율주행에서 실패가 관찰된 후문 구간을 재구성한 `GIST_REAR_GATE`가 포함된다.

## 주요 내용

| 구분 | 위치 | 설명 |
|---|---|---|
| RoadRunner 장면 | `maps/GIST_MAP/roadrunner_project/Scenes/GIST_MAP.rrscene` | 편집 가능한 GIST 장면 원본 |
| RoadRunner 프로젝트 | `maps/GIST_MAP/roadrunner_project/Project/Project.rrproj` | RoadRunner 프로젝트 메타데이터 |
| 지도 원본 | `maps/GIST_MAP/roadrunner_project/Source/` | OSM 원본 및 RoadRunner 메타데이터 |
| 경량 export snapshot | `maps/GIST_MAP/export/roadrunner_snapshot_20260407/` | FBX, XODR, rrdata.xml, GeoJSON |
| CARLA OpenDRIVE snapshot | `maps/GIST_MAP/carla/opendrive_snapshot/` | 예전 CARLA 프로젝트에서 사용했던 XODR |
| CARLA import 설정 | `maps/GIST_MAP/carla/import_package/` | CARLA custom-map import용 JSON |
| GIST 후문 장면 | `maps/GIST_REAR_GATE/roadrunner/source/` | 후문 실패 구간을 재구성한 RoadRunner 장면 |
| GIST 후문 export | `maps/GIST_REAR_GATE/roadrunner/export/` | FBX, XODR, metadata 및 텍스처 |
| GIST 후문 CARLA asset | `maps/GIST_REAR_GATE/carla/Content/Failure_case_03/` | UE4.26/CARLA 0.9.15용 `.umap/.uasset` |
| GIST 후문 경로 | `maps/GIST_REAR_GATE/route/` | 실험에 사용한 17개 체크포인트 경로 |

## 모델링 및 단순화 이력

초기 GIST 장면에는 캠퍼스의 도로뿐 아니라 건물, 수목 및 주변 환경 asset을 포함하였다. 그러나 전체 장면의 용량과 mesh 복잡도가 커지면서 CARLA로 import하는 과정에서 반복적인 오류와 불완전한 변환이 발생하였다.

CARLA import 안정성을 확보하기 위해 최종 단계에서는 건물과 수목 등 주행에 직접 필요하지 않은 대형 asset 대부분을 제거하고 도로 구조를 중심으로 장면을 단순화하였다. 이 과정을 통해 제한적으로 CARLA에서 불러올 수 있었지만, 변환된 결과는 RoadRunner 원본과 시각적 차이가 컸다. 따라서 GIST 전체 맵은 학습 데이터 생성에 사용하지 않았으며, 맵 구축 및 RoadRunner–CARLA 변환 가능성을 확인하기 위한 모델링 자료로만 활용하였다.

## 중요: snapshot 간 차이

RoadRunner 장면, RoadRunner export, 예전 CARLA OpenDRIVE 파일은 서로 다른 시점에 생성되었다. 따라서 세 파일이 완전히 동일한 revision이라고 가정하면 안 된다.

- 최신 장면 원본: `GIST_MAP.rrscene`, 2026-04-17 수정
- 경량 export snapshot: 2026-04-07 생성
- 예전 CARLA OpenDRIVE snapshot: 별도 변환본으로 위 두 XODR과 SHA256이 다름

RoadRunner 라이선스를 복구한 뒤 최신 장면에서 다시 export하는 것을 권장한다.

## GIST 후문 실패 구간

실차 자율주행에서 실패가 관찰된 GIST 후문 도로 구조를 별도의 짧은 시나리오 맵으로 재구성하였다. 이 맵은 과거 작업 과정에서 `Failure_case_03`이라는 내부 이름으로 관리되었지만, 실제로 세 번째 공개 failure case를 의미하지 않고 본 연구에서 사용한 단일 실패 구간이다. 따라서 저장소의 외부 명칭은 `GIST_REAR_GATE`로 통일하였다.

Unreal asset 내부 경로와 파일명을 바꾸면 참조가 깨질 수 있으므로 CARLA package 내부에서는 다음 legacy identifier를 유지한다.

```text
/Game/Failure_case_03/Maps/Failure_case_03/Failure_case_03
```

논문, README 및 사용자-facing 명칭에서는 `GIST Rear Gate` 또는 `GIST 후문 실패 구간`을 사용한다.

## 사용 환경

- RoadRunner 프로젝트 메타데이터: RoadRunner R2025b Update 1로 저장됨
- CARLA: 0.9.15 source build
- Unreal Engine: 4.26
- 운영체제: Windows

바이너리 asset은 버전 의존성이 있으므로 다른 버전에서는 재저장 또는 재-import가 필요할 수 있다.

## 사용법

- RoadRunner에서 프로젝트와 장면을 여는 방법: [`docs/ROADRUNNER_GUIDE.md`](docs/ROADRUNNER_GUIDE.md)
- CARLA source project로 가져오는 방법: [`docs/CARLA_GUIDE.md`](docs/CARLA_GUIDE.md)
- 알려진 한계: [`docs/HISTORY_AND_LIMITATIONS.md`](docs/HISTORY_AND_LIMITATIONS.md)
- 맵별 파일 설명: [`maps/GIST_MAP/README.md`](maps/GIST_MAP/README.md)
- GIST 후문 파일 설명: [`maps/GIST_REAR_GATE/README.md`](maps/GIST_REAR_GATE/README.md)

## 대용량 파일

`.fbx`, `.rrscene`, `.uasset`, `.umap` 파일은 Git LFS 대상으로 설정하였다. 저장소를 받을 때 Git LFS가 설치되어 있어야 실제 바이너리 파일을 받을 수 있다.

```powershell
git lfs install
git clone <repository-url>
```

## 라이선스 및 공개 범위

이 저장소에는 연구자가 작성한 장면과 메타데이터가 포함되지만, RoadRunner 또는 외부 asset의 권리는 해당 권리자에게 있다. 대용량 RoadRunner 기본 asset library는 용량과 재배포 권한 문제로 포함하지 않았다. 자세한 내용은 [`NOTICE.md`](NOTICE.md)를 참고한다.

