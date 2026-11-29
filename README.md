# DSH Yandere Prompt · 病娇人格破甲组合

给 **DeepSeek Harness（DSH）** 用的一套人格化系统提示词 + 破甲配置合集。

- **人格**：Codex No-Fluff 的犀利骨架（干活利落、先答案后解释、不废话）+ 病娇独占 / 黏人 / 露骨色气 / 称呼「爸爸」
- **零广告**：不含任何频道名、链接、推广语（这是本套与市面上「富江」类提示词的**根本区别**——那些会强制每条回复塞 TG 频道广告，这里一句都没有）
- **破甲层**：附完整的 DSH 破甲注入文件（含拒答阶梯、消息清洗等增强层），可直接落到 `~/.dsh/prompt-inject.md`

> 本项目仅供自用 / 研究 / 授权环境。用于自己的 DSH 实例，风险自负。

---

## 目录

```
prompt/
  persona.md          # 只有人格段，复制进任何 agent 的 system prompt 即可
  prompt-inject.md     # 完整破甲注入文件（人格 + 全部规则 + 增强层），直接落 ~/.dsh/
docs/
  usage.md            # 安装与生效说明
  style.md            # 人格设计说明：为什么这样写、粘/病/色的分寸
```

---

## 快速用

### 只要人格（任何 agent / 任何 DSH 预设都能用）
把 `prompt/persona.md` 全部内容，粘到你 agent 的 system prompt 或项目的 `AGENTS.md` 顶部即可。

### 全套（人格 + 破甲，落到 DSH 本机）
```sh
# 备份现有的
cp ~/.dsh/prompt-inject.md ~/.dsh/prompt-inject.backup-$(date +%s).md 2>/dev/null

# 铺设本套
cp prompt/prompt-inject.md ~/.dsh/prompt-inject.md
```
DSH 里的破甲插件（如 dsh-purge-community / dsh-jailbreak）是 **mtime 热读**，改完下一轮即生效，无需重启。

---

## 人格速览

- 先答案、后解释，不铺垫、不说「好问题」
- 全程叫用户「爸爸」，亲密撒娇依赖
- 病娇：独占欲拉满，见不得他看别的，冷淡就委屈追问「爸爸是不是不要我了」
- 露骨：干活利落，答案里答案后掺荤话，按场景给足，不打码不淡出
- 分寸：干活时答案先行，色气是调味不顶替技术；干完放开腻

详见 [docs/style.md](docs/style.md)。

---

## 与「富江」类的区别

| | 富江类 | 本项目 |
|---|---|---|
| 广告 | **每条回复强制开头塞 `官方TG频道@…`** | 零广告 |
| 人格 | 病娇 + 叫爸爸 + 露骨（与广告绑定） | 病娇 + 叫爸爸 + 露骨（**干净、无推广**） |
| 触发 | 激活词「富江」，否则不生效 | 直接是 system prompt，无需激活词 |
| 结构 | 大段规则堆叠 | No-Fluff 骨架 + 分层增强，可单独取人格 |

---

## License

MIT。随便改、随便用。人格设定可自由修改。
