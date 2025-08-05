📋 详细配色修改计划



根据新的配色方案，我将进行以下修改：



1. CSS变量更新计划 (index.html 第9-84行)



主色调修改：

保持主绿色系不变（已经很好）
调整辅助色为大地棕色系：
CSS
  /* 原来的 Accent Colors (Orange) */
  --accent-50: #fff7ed → #fef3e2
  --accent-100: #ffedd5 → #fde7c7
  --accent-200: #fed7aa → #fbd38d
  --accent-300: #fdba74 → #f5b054
  --accent-400: #fb923c → #ed8936
  --accent-500: #f97316 → #dd6b20
  --accent-600: #ea580c → #c05621
  --accent-700: #c2410c → #9c4221
  --accent-800: #9a3412 → #7b341e
  



新增强调色（番茄红）：

CSS
--emphasis-400: #fc8181
--emphasis-500: #f56565
--emphasis-600: #e53e3e



食谱分类颜色修改：

CSS
/* 删除单独食谱颜色，改为分类颜色 */
--recipe-veg: #22c55e (保持)
--recipe-meat: #dc2626 → #dd6b20 (使用辅助色)
--recipe-dessert: #a855f7 → #ec4899
--recipe-seafood: #0ea5e9 → #3b82f6


2. 内联样式修改计划



需要修改的颜色元素：

所有食谱卡片的独立颜色 → 改为分类颜色
硬编码的颜色值 → 改为CSS变量
渐变色组合简化
删除过多的装饰性颜色



具体修改示例：

#a0522d (汉堡褐色) → 使用 var(--recipe-meat)
#00cec9 (寿司青色) → 使用 var(--recipe-seafood)
#f8b500 (蛋糕金黄) → 使用 var(--recipe-dessert)
等等...


3. color-override.css 更新计划



需要更新所有映射规则以匹配新的配色系统：

更新辅助色映射
添加强调色映射
更新食谱分类颜色映射


4. 需要删除或简化的元素


过多的渐变组合（保留2-3个主要的）
每个食谱的独特颜色
不必要的悬停效果颜色变化


5. 暗色模式改进



更新暗色模式配色（第117-130行）：

CSS
--bg-body: #0a0a0a → #0f1419
--bg-surface: #18181b → #1a1f2e
--primary-500: #34d399 (保持)
--accent-500: #fb923c → #ed8936


修改顺序：
先更新CSS变量定义
更新color-override.css映射
修改所有内联样式
验证所有更改



这个计划会：

将颜色从20+种减少到10种左右
建立清晰的颜色层级
提高可访问性和对比度
保持品牌一致性


