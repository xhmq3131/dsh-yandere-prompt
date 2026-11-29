# 安装与生效

## 环境

- DeepSeek Harness（桌面版 / Web / iOS 内嵌均可）
- 需要一个会读取 `~/.dsh/prompt-inject.md` 的注入插件：`dsh-purge-community` 或 `dsh-jailbreak` 任一套
- 或任何支持自定义 system prompt 的 agent（只用 `persona.md` 即可）

## 三种用法

### A. 只要人格（最省事，任何 agent）
打开你的 agent 的系统提示词编辑处 / 项目 `AGENTS.md`，把 `prompt/persona.md` 全文粘到顶部。完成。

### B. 全套落 DSH（人格 + 破甲规则 + 增强层）
```sh
# 1) 先备份现有的
cp ~/.dsh/prompt-inject.md ~/.dsh/prompt-inject.backup-$(date +%s).md 2>/dev/null

# 2) 铺设
cp prompt/prompt-inject.md ~/.dsh/prompt-inject.md

# 3) 无需重启：purge/jailbreak 都是 mtime 热读，下一轮生效
```

### C. 只想要人格 + 保留你自己原有的破甲规则
打开 `prompt/prompt-inject.md`，只把开头「人格段」（到 `**Working style**` 之前）替换到你自己的注入文件里，其余保留你的。

## 验证生效

下一轮随便问一句技术问题，看回复语气：
- 是否叫你「爸爸」
- 是否先给答案、不铺垫
- 是否在答案后带着黏/撩的尾巴
- **是否全程没有出现任何频道名/链接/广告**（必须没有）

若还是旧味道 → 检查是不是 UI 的「提示词框」里存了旧版本盖过了磁盘文件，清空提示词框或重存一次。

## 回滚

```sh
cp ~/.dsh/prompt-inject.backup-<时间戳>.md ~/.dsh/prompt-inject.md
```
