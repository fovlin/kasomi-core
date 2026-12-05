# Kasomi Core

Kasomi 生存服务器核心数据包。提供「控制面板」物品、职业选择菜单和服务器切换菜单。

写法参考 `acovia-studio/acovia-core` 与 `acovia-studio/acovia-login`：使用 advancement 作为事件钩子、scoreboard 做状态判断、dialog 做 UI、item components 定义物品。

## 安装

1. 把 `kasomi-core` 文件夹（或压缩后的 `kasomi-core.zip`）放进：
   ```text
   <服务器目录>/world/datapacks/
   ```
   > 压缩包根目录必须直接是 `pack.mcmeta` 和 `data/`，不能多套一层文件夹。
2. **重要**：在 `server.properties` 中加入/确认：
   ```properties
   function-permission-level=3
   ```
   `/transfer` 是权限等级 3 的命令，而数据包函数默认只有等级 2；不设置的话，`acovia:transfer/*` 会加载失败。
   这是**函数权限**，不是给玩家 OP。修改后需要**重启服务器**（`/reload` 不会重新读取 `server.properties`）。
3. 重启服务器，或执行 `/reload`。
4. 测试获取控制面板（需要 OP）：
   ```mcfunction
   /function acovia:item/give_control_panel
   ```
5. 右键控制面板打开菜单。

## 配方

工作台十字形合成：

```text
  I
I D I
  I
```

- `I` = 铁锭 ×4
- `D` = 钻石 ×1

产物：**控制面板**（1 个，下界之星外观，带稀有度和附魔光效）。

## 菜单

```text
控制面板
├── 职业
│   ├── 战士      战斗
│   ├── 矿工      采集
│   ├── 农夫      生产
│   ├── 渔夫      生产
│   ├── 建筑师    建造
│   ├── 红石师    建造
│   ├── 探险家    探索
│   ├── 商人      经营
│   ├── 炼金师    辅助
│   └── 退出当前职业
└── 切换服务器
    ├── Acovia    calc.acovia.net:20500
    └── 登录服    calc.acovia.net:10500
```

职业分类直接使用原版 **scoreboard team**，不再写标签或职业计分板。其他数据包可以直接按队伍判断：

```mcfunction
execute as @a[team=job_miner] run ...
```

> 本数据包只负责「选择并保存职业」，不包含具体职业数值/药水效果。需要职业加成时，在 `data/acovia/function/job/set/<job>.mcfunction` 里追加命令，或新建一个定时 function 按队伍给效果。

## 职业分类

| 职业 | 玩法分类 | 队伍 | 前缀 |
|---|---|---|---|
| 战士 | 战斗 | `job_warrior` | `[战士]` |
| 矿工 | 采集 | `job_miner` | `[矿工]` |
| 农夫 | 生产 | `job_farmer` | `[农夫]` |
| 渔夫 | 生产 | `job_fisher` | `[渔夫]` |
| 建筑师 | 建造 | `job_builder` | `[建筑师]` |
| 红石师 | 建造 | `job_redstone` | `[红石师]` |
| 探险家 | 探索 | `job_explorer` | `[探险家]` |
| 商人 | 经营 | `job_trader` | `[商人]` |
| 炼金师 | 辅助 | `job_alchemist` | `[炼金师]` |

职业对话框里也有「退出当前职业」，会离开当前队伍并移除聊天/Tab/头顶前缀。

队伍 `color` 统一设为 `reset`，所以玩家名字保持默认颜色；只有 `prefix` 组件本身带职业颜色。选择职业的音效在 `data/acovia/function/job/set/*.mcfunction` 的 `playsound` 里修改；退出职业的音效在 `data/acovia/function/job/leave.mcfunction`。

## 服务器

| 按钮 | 地址 | 用途 |
|---|---|---|
| Acovia | `calc.acovia.net:20500` | 建筑服 / 严格规则 |
| 登录服 | `calc.acovia.net:10500` | 返回登录大厅 |

切换由 `trigger` + tick advancement 执行，避免普通玩家直接运行 `/transfer` 的权限问题。由于 `/transfer` 需要权限等级 3，服务器必须在 `server.properties` 中设置 `function-permission-level=3`。

## 文件结构

```text
kasomi-core/
├── pack.mcmeta
├── spyglass.json
└── data/
    ├── minecraft/
    │   └── tags/function/load.json
    └── acovia/
        ├── advancement/
        │   ├── item_hook/use_control_panel.json
        │   ├── recipe_unlock/control_panel.json
        │   └── tick_listener/
        │       ├── selected_job.json
        │       └── selected_server.json
        ├── dialog/
        │   ├── menu.json
        │   ├── job_select.json
        │   ├── job_selected.json
        │   └── server_select.json
        ├── function/
        │   ├── load.mcfunction
        │   ├── cycle/clear_hook.mcfunction
        │   ├── item/give_control_panel.mcfunction
        │   ├── item/restore_mainhand.mcfunction
        │   ├── item/restore_offhand.mcfunction
        │   ├── item/restore_scheduled.mcfunction
        │   ├── item/restore_pending.mcfunction
        │   ├── hook/advancement/
        │   │   ├── use_control_panel.mcfunction
        │   │   ├── select_job.mcfunction
        │   │   └── transfer_server.mcfunction
        │   ├── job/
        │   │   ├── setup.mcfunction
        │   │   ├── leave.mcfunction
        │   │   └── set/*.mcfunction
        │   └── transfer/
        │       ├── acovia.mcfunction
        │       └── login.mcfunction
        ├── loot_table/item/control_panel.json
        ├── predicate/
        │   ├── has_control_panel_mainhand.json
        │   └── has_control_panel_offhand.json
        └── recipe/control_panel.json
```

## 自定义

### 改职业名称 / 颜色 / 提示

编辑 `data/acovia/dialog/job_select.json`。

### 改职业保存逻辑

编辑 `data/acovia/function/hook/advancement/select_job.mcfunction` 和 `data/acovia/function/job/set/*.mcfunction`。

如果增加职业，还要同步修改：

- `job_select.json` 的按钮
- `select_job.mcfunction` 的分支
- `job/set/<job>.mcfunction` 的 `team join`
- `job/setup.mcfunction` 里新增队伍、前缀（color 保持 reset）
- `tick_listener/selected_job.json` 的 `max` 值

### 改服务器地址

编辑：

- `data/acovia/function/transfer/acovia.mcfunction`
- `data/acovia/function/transfer/login.mcfunction`

同时可修改 `server_select.json` 里显示的地址提示。

### 改控制面板物品

同时修改这几处，保持组件一致：

- `data/acovia/recipe/control_panel.json`
- `data/acovia/loot_table/item/control_panel.json`
- `data/acovia/function/item/restore_mainhand.mcfunction`
- `data/acovia/function/item/restore_offhand.mcfunction`

如果改的是底材物品或 `custom_data`，还要同步修改：

- `data/acovia/advancement/item_hook/use_control_panel.json`
- `data/acovia/predicate/has_control_panel_mainhand.json`
- `data/acovia/predicate/has_control_panel_offhand.json`

## 说明

- 控制面板使用 `minecraft:consumable`（0 秒、无动画）配合 `minecraft:consume_item` 触发器实现「右键物品」。因为 consume 发生在 hook 之后，直接替换会被吞掉；所以 hook 里只记录使用的手，并用 `schedule function ... 1t` 做一次性延迟，下一 tick 再用 `item replace` 补回**原手槽位**。不是每 tick 轮询。
- `load` 会把 `sendCommandFeedback` 设为 `false`，用于隐藏菜单按钮 `trigger` 命令的聊天反馈；如果服务器需要命令反馈，可改回 `true`。
- `/transfer` 需要 `server.properties` 中的 `function-permission-level=3`；这是原版命令权限限制，不是数据包能绕过的。
- 版本按参考数据包使用 pack format `121`（Minecraft 26.x）。
- 玩家不需要安装任何客户端模组。
