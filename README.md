# Kasomi Core

Kasomi 生存服务器核心数据包。提供「控制面板」物品、职业选择菜单和服务器切换菜单。

写法参考 `acovia-studio/acovia-core` 与 `acovia-studio/acovia-login`：使用 advancement 作为事件钩子、scoreboard 做状态判断、dialog 做 UI、item components 定义物品。

## 单分发架构

只保留一条 tick advancement：

```text
acovia:tick_listener/trigger_command_poi
```

它只在 `command_poi` 不是稳态 `1` 时触发，由：

```text
acovia:hook/advancement/trigger_command_poi
```

统一分发，`return run function` 立即返回，命令函数执行完把分数重置为 `1`。

每个功能区占 32 个数字：

| 范围 | 区域 | 值 |
|---:|---|---|
| `0..31` | 玩家状态 | `0` 新玩家；`1` 已初始化；`2..31` 预留 |
| `32..63` | 控制面板 | `32..63` 预留 |
| `64..95` | 职业 | `64..72` 当前九个职业；`73..94` 未来职业；`95` 退出职业 |
| `96..127` | 服务器 | `96` Acovia；`97` 登录服；`98..127` 预留 |

新玩家没有分数时，tick advancement 的 inverted predicate 会匹配；dispatcher 先 `add 0`，再走 `initialize_player`。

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

| 职业 | 玩法分类 | Command POI | 队伍 | 前缀 |
|---|---|---|---:|---|
| 战士 | 战斗 | `64` | `job_warrior` | `[战士]` |
| 矿工 | 采集 | `65` | `job_miner` | `[矿工]` |
| 农夫 | 生产 | `66` | `job_farmer` | `[农夫]` |
| 渔夫 | 生产 | `67` | `job_fisher` | `[渔夫]` |
| 建筑师 | 建造 | `68` | `job_builder` | `[建筑师]` |
| 红石师 | 建造 | `69` | `job_redstone` | `[红石师]` |
| 探险家 | 探索 | `70` | `job_explorer` | `[探险家]` |
| 商人 | 经营 | `71` | `job_trader` | `[商人]` |
| 炼金师 | 辅助 | `72` | `job_alchemist` | `[炼金师]` |

`95` 是「退出当前职业」；`73..94` 预留给以后新增职业。

职业对话框里也有「退出当前职业」，会离开当前队伍并移除聊天/Tab/头顶前缀。

队伍 `color` 统一设为 `reset`，所以玩家名字保持默认颜色；只有 `prefix` 组件本身带职业颜色。选择职业的音效在 `data/acovia/function/job/set/*.mcfunction` 的 `playsound` 里修改；退出职业的音效在 `data/acovia/function/job/leave.mcfunction`。

## 服务器

| 按钮 | 地址 | 用途 |
|---|---|---|
| Acovia | `calc.acovia.net:20500` | 建筑服 / 严格规则 |
| 登录服 | `calc.acovia.net:10500` | 返回登录大厅 |

切换由 `trigger command_poi` + 单 tick 分发执行，避免普通玩家直接运行 `/transfer` 的权限问题。由于 `/transfer` 需要权限等级 3，服务器必须在 `server.properties` 中设置 `function-permission-level=3`。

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
        │   ├── item_hook/
        │   │   ├── use_control_panel_mainhand.json
        │   │   ├── use_control_panel_offhand.json
        │   │   └── use_control_panel_fallback.json
        │   └── tick_listener/trigger_command_poi.json
        ├── dialog/
        │   ├── menu.json
        │   ├── job_select.json
        │   ├── job_selected.json
        │   └── server_select.json
        ├── function/
        │   ├── load.mcfunction
        │   ├── cycle/clear_hook.mcfunction
        │   ├── item/
        │   │   ├── give_control_panel.mcfunction
        │   │   ├── restore_mainhand.mcfunction
        │   │   ├── restore_offhand.mcfunction
        │   │   ├── restore_inventory.mcfunction
        │   │   ├── restore_mainhand_scheduled.mcfunction
        │   │   ├── restore_offhand_scheduled.mcfunction
        │   │   └── restore_inventory_scheduled.mcfunction
        │   ├── hook/advancement/
        │   │   ├── use_control_panel_mainhand.mcfunction
        │   │   ├── use_control_panel_offhand.mcfunction
        │   │   ├── use_control_panel_fallback.mcfunction
        │   │   └── trigger_command_poi.mcfunction
        │   ├── job/
        │   │   ├── setup.mcfunction
        │   │   ├── leave.mcfunction
        │   │   └── set/*.mcfunction
        │   ├── poi_command/
        │   │   ├── initialize_player.mcfunction
        │   │   ├── reserved_state.mcfunction
        │   │   ├── select_*.mcfunction
        │   │   ├── leave_job.mcfunction
        │   │   └── switch_to_*.mcfunction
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

编辑 `data/acovia/function/poi_command/select_*.mcfunction` 和 `data/acovia/function/job/set/*.mcfunction`。

如果增加职业，还要同步修改：

- `job_select.json` 的按钮（`trigger command_poi set 73..94` 里下一个空位）
- `hook/advancement/trigger_command_poi.mcfunction` 的分支
- 新增 `poi_command/select_<job>.mcfunction`
- `job/set/<job>.mcfunction` 的 `team join`
- `job/setup.mcfunction` 里新增队伍、前缀（color 保持 reset）
- `job/leave.mcfunction` 里新增该队伍的离开检查

### 改服务器地址

编辑：

- `data/acovia/function/transfer/acovia.mcfunction`
- `data/acovia/function/transfer/login.mcfunction`

同时可修改 `server_select.json` 里显示的地址提示。

### 改控制面板物品

同时修改这两处，保持组件一致：

- `data/acovia/recipe/control_panel.json`
- `data/acovia/loot_table/item/control_panel.json`

三个 `use_control_panel_*` advancement 只负责分类和调度；恢复函数仍从同一个战利品表 `loot replace` / `loot give`。

如果改的是底材物品或 `custom_data`，还要同步修改：

- `data/acovia/advancement/item_hook/use_control_panel_mainhand.json`
- `data/acovia/advancement/item_hook/use_control_panel_offhand.json`
- `data/acovia/advancement/item_hook/use_control_panel_fallback.json`
- `data/acovia/predicate/has_control_panel_mainhand.json`
- `data/acovia/predicate/has_control_panel_offhand.json`

## 说明

- 控制面板使用 `minecraft:consumable`（0 秒、无动画）配合 `minecraft:consume_item` 触发器实现「右键物品」。三个 advancement 在触发时按 `has_control_panel_mainhand` / `has_control_panel_offhand` 分类为主手、副手或 fallback，然后 `schedule` 下一 tick 的恢复函数；调度函数按 advancement criterion 找到玩家，`loot replace` / `loot give` 后再 revoke。没有 `acovia_restore` 计分板，也没有 tag 或每 tick 轮询。`consume_item` 是事件驱动的，只有真正消耗物品时才评估这三个 advancement。
- `load` 会把 `sendCommandFeedback` 设为 `false`，用于隐藏菜单按钮 `trigger` 命令的聊天反馈；如果服务器需要命令反馈，可改回 `true`。
- `/transfer` 需要 `server.properties` 中的 `function-permission-level=3`；这是原版命令权限限制，不是数据包能绕过的。
- 版本按参考数据包使用 pack format `121`（Minecraft 26.x）。
- 玩家不需要安装任何客户端模组。
