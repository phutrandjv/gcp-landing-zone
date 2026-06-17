# Module: folder-hierarchy

Dựng cây folder 2 cấp:
```
parent
├── common
├── bootstrap
└── environments
    ├── development
    ├── staging
    └── production
```
`top_level_folders` phải chứa giá trị `environments_parent_key` (mặc định "environments").
