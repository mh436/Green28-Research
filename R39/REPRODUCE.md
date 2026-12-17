# R39 复核与恢复

## 日常复核

在 Git 树的 `R39` 或解压的 `Green28-R39` 目录内，用 Python 3.11 以上版本执行以下命令。只使用标准库，不启动 Lean。

```powershell
python -X utf8 -S -B scripts/archive.py --full
python -X utf8 -S -B scripts/tamper.py
```

第一条复算输入散列、导入键、历史记录、公理、资源限制和整数控制。若审查 ZIP 已存在，还会核对 ZIP 声明和全部条目。第二条在内存中改变各项输入，要求逐一拒绝。重打包使用 `scripts/archive.py --full --pack`。压缩字节依赖 Python 和 zlib 版本。摘要校验文件、恢复记录和两个包本身均在提交清单之外。

## 增量包

候选的唯一父提交为 `4984e8f66366f88ba679cbfff24fdc67900c739d`。在含该提交的独立复核库中，包放在库外的上级目录，以下命令可验证提交链与增量范围。

```powershell
git bundle verify ../Green28-R39.bundle
git fetch ../Green28-R39.bundle refs/heads/codex/r39:refs/heads/review-r39
git rev-list --parents -n 1 review-r39
git diff --check 4984e8f66366f88ba679cbfff24fdc67900c739d review-r39
git diff --name-only 4984e8f66366f88ba679cbfff24fdc67900c739d review-r39
```

研究侧生成增量时先打审查包，再用 `python -X utf8 -S -B scripts/candidate.py --parent-repo ../Green28-R38/.build/history.git` 创建本轮独立库。脚本以父库对象为只读来源，在另一个临时库中确认起始时不含候选，然后核对包、恢复、比较全部文件、重打 ZIP 和执行篡改测试，结果写入 `ARCHIVE.json`。

## 新证明或明确疑点

守护验证依赖项目锁定的 Lean 4.12.0 Windows 编译器、R17 全机共享自适应守护器、锁定依赖及 [历史对象清单](logs/verification.json)。这些本地对象和第三方依赖不装入审查 ZIP。示例 `scripts/site.example.json` 的相对路径以运行目录为基准。把它另存为未跟踪的 `site.json`，填写历史库、编译器、共享守护器、依赖库以及所有 340 个历史对象的查找根目录。若编译库不在依赖目录的默认位置，使用 `library_overlay` 指明。包内守护器副本用于摘要绑定。项目所有轮次共用同一台机器的互斥入口。

选择能回答问题的最小新增模块，例如运行 `python -X utf8 -S -B scripts/check.py --config site.json Correlation39`。已成功且记录一致的输入会跳过。仅当需要从空项目对象目录重验本轮全部新模块时，在独立副本中显式使用以下命令。

```powershell
python -X utf8 -S -B scripts/audit.py
python -X utf8 -S -B scripts/check.py --config site.json --rebuild AuditR39
```

新审计输出 `.build/run/AuditR39.txt` 可与 `logs/audit.txt` 比较。历史对象仍按摘要复用。研究侧的 `scripts/freeze.py` 保存当前运行记录，依赖运行当时的原始诊断，不能重造历史时间或内存数据。故意失败的独立对照不在常规编译链中。
