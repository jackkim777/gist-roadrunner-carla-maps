# GIST_MAP 파일 설명

## RoadRunner 원본

```text
roadrunner_project/
├── Project/Project.rrproj
├── Scenes/GIST_MAP.rrscene
└── Source/
    ├── map.osm
    └── map.osm.rrmeta
```

`GIST_MAP.rrscene`은 현재 확인된 최신 장면 원본이다. 전체 RoadRunner 기본 asset library는 포함하지 않는다.

## RoadRunner export snapshot

```text
export/roadrunner_snapshot_20260407/
├── GIST_MAP.fbx
├── GIST_MAP.xodr
├── GIST_MAP.rrdata.xml
└── GIST_MAP.geojson
```

이 폴더는 2026-04-07 전후에 생성된 snapshot이다. 장면 원본은 이후 2026-04-17에 수정되었으므로 완전히 동일한 revision이 아니다.

## CARLA snapshot

```text
carla/
├── opendrive_snapshot/GIST_MAP.xodr
└── import_package/GIST_MAP.json
```

`opendrive_snapshot/GIST_MAP.xodr`은 예전 CARLA project에 남아 있던 파일이다. RoadRunner export 폴더의 XODR과 내용이 다르다.

## 학습 사용 여부

사용하지 않음. CARLA import 안정화를 위해 환경 asset을 대폭 제거했으며, 변환 결과가 RoadRunner 원본과 시각적으로 달라 학습 데이터 생성에 적합하지 않다고 판단하였다.

