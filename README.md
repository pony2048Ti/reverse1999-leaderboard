# 《重返未来：1999》新版民间挑战榜单（鬃毛邮报 × 焦点闪回）

融合 **鬃毛邮报（Mane's Bulletin）调查积分榜** 与 **焦点闪回（Flashback Archive）最短回合榜** 的纯静态双榜 Web 前端，严格结合国际服官方榜单阅读顺序（排名 → 调查员 → 阵容 → 成绩）与 4.1「亚特兰蒂斯谋杀案」实机 UI 视觉语言（老报纸网点纸张、1px 细边框、方框罗马调查编号、双语标题与实机编队竖卡），完整兼容旧版两站的 Supabase 实时数据、筛选排序与投稿审核规则。

## 本地预览入口

```powershell
node "C:\Users\Lenovo\.gemini\antigravity\scratch\reverse1999-leaderboard\server.mjs"
```

启动后在浏览器访问：
- 鬃毛邮报调查积分榜：`http://127.0.0.1:4199/#mane/scores`
- 鬃毛邮报主 C 总分榜：`http://127.0.0.1:4199/#mane/totals`
- 焦点闪回关卡排行榜：`http://127.0.0.1:4199/#flashback/leaderboard`
- 焦点闪回主 C 榜 / 玩家荣誉：`http://127.0.0.1:4199/#flashback/carries`、`http://127.0.0.1:4199/#flashback/players`

## 本地参考素材

实机截图保留在本地 `./refs/` 目录（`game-mane-atlantis.png`、`game-mane-survey.png`、`game-mane-boss.png`、`game-mane-team.png`、`game-mane-appraisal.png`），仅作视觉还原参考，不参与线上发布。
