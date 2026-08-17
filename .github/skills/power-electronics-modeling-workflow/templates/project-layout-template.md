# 电力电子工作单元目录模板

```text
<repository-root>/
├─ README.md
├─ .github/
│  ├─ skill.md
│  └─ templates/
├─ <unit>_<topic>.md
├─ models/
│  ├─ <unit>_<model>.slx
│  ├─ 2021a/
│  ├─ 2022a/
│  ├─ 2023a/
│  ├─ 2024a/
│  └─ 2025a/
├─ scripts/
│  ├─ <unit>_parameters.m
│  ├─ <unit>_run_*.m
│  ├─ <unit>_plot_*.m
│  ├─ <unit>_compare_*.m
│  └─ export_*.m
├─ assets/
│  └─ <unit>_<purpose>_<case>.png
└─ results/
   ├─ <unit>_<case>.mat
   └─ <unit>_<case>.csv
```

规则：

- `<unit>` 是稳定的工程对象名，不强制使用 `Section_XX`。
- `models/` 只放 `.slx`，兼容副本按 `YYYYa` 分目录。
- `scripts/` 按参数、参考、验证、绘图、导出职责拆分。
- `assets/` 的新交付图统一使用 `.png`。
- `results/` 只放数值结果和表格。
- 工况使用小写 `snake_case`，并贯穿文件名、结果结构和图标题。
- 缓存文件 `.slxc`、`slprj/`、`.autosave`、`.asv` 不属于交付物。
