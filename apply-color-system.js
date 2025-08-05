#!/usr/bin/env node

/**
 * 批量应用新配色系统的脚本
 * 将所有Tailwind颜色类替换为CSS变量
 */

const fs = require('fs');
const path = require('path');

// 读取HTML文件
const htmlPath = path.join(__dirname, 'index.html');
let html = fs.readFileSync(htmlPath, 'utf8');

// 颜色映射规则
const colorMappings = {
  // 背景色映射
  backgrounds: [
    // 主色系
    { from: /bg-green-50/g, to: 'var(--primary-50)' },
    { from: /bg-green-100/g, to: 'var(--primary-100)' },
    { from: /bg-green-200/g, to: 'var(--primary-200)' },
    { from: /bg-green-300/g, to: 'var(--primary-300)' },
    { from: /bg-green-400/g, to: 'var(--primary-400)' },
    { from: /bg-green-500/g, to: 'var(--primary-500)' },
    { from: /bg-green-600/g, to: 'var(--primary-600)' },
    
    // 辅助色系
    { from: /bg-orange-500/g, to: 'var(--accent-500)' },
    { from: /bg-orange-400/g, to: 'var(--accent-400)' },
    { from: /bg-yellow-500/g, to: 'var(--warning)' },
    { from: /bg-red-500/g, to: 'var(--error)' },
    { from: /bg-blue-500/g, to: 'var(--info)' },
    
    // 中性色系
    { from: /bg-white/g, to: 'var(--bg-surface)' },
    { from: /bg-gray-50/g, to: 'var(--neutral-50)' },
    { from: /bg-gray-100/g, to: 'var(--neutral-100)' },
    { from: /bg-gray-200/g, to: 'var(--neutral-200)' },
  ],
  
  // 文字颜色映射
  textColors: [
    { from: /text-green-600/g, to: 'var(--primary-600)' },
    { from: /text-green-300/g, to: 'var(--primary-300)' },
    { from: /text-blue-600/g, to: 'var(--info)' },
    { from: /text-gray-800/g, to: 'var(--text-primary)' },
    { from: /text-gray-700/g, to: 'var(--text-primary)' },
    { from: /text-gray-600/g, to: 'var(--text-secondary)' },
    { from: /text-gray-500/g, to: 'var(--text-muted)' },
    { from: /text-gray-300/g, to: 'var(--neutral-300)' },
  ],
  
  // 边框颜色映射
  borderColors: [
    { from: /border-green-100/g, to: 'var(--primary-100)' },
    { from: /border-green-200/g, to: 'var(--primary-200)' },
    { from: /border-green-300/g, to: 'var(--primary-300)' },
    { from: /border-green-400/g, to: 'var(--primary-400)' },
    { from: /border-blue-200/g, to: 'var(--recipe-seafood-border)' },
    { from: /border-blue-400/g, to: 'var(--recipe-seafood-border)' },
    { from: /border-yellow-300/g, to: 'var(--accent-300)' },
    { from: /border-purple-200/g, to: 'var(--recipe-dessert-border)' },
    { from: /border-gray-200/g, to: 'var(--border-default)' },
    { from: /border-gray-300/g, to: 'var(--border-hover)' },
  ]
};

// 替换函数
function replaceColors(content) {
  let result = content;
  
  // 替换背景色
  colorMappings.backgrounds.forEach(mapping => {
    result = result.replace(mapping.from, `" style="background: ${mapping.to}"`);
  });
  
  // 替换文字颜色
  colorMappings.textColors.forEach(mapping => {
    result = result.replace(mapping.from, `" style="color: ${mapping.to}"`);
  });
  
  // 替换边框颜色
  colorMappings.borderColors.forEach(mapping => {
    result = result.replace(mapping.from, `" style="border-color: ${mapping.to}"`);
  });
  
  // 特殊处理：阴影类
  result = result.replace(/shadow-lg/g, '" style="box-shadow: var(--shadow-lg)"');
  result = result.replace(/shadow-xl/g, '" style="box-shadow: var(--shadow-xl)"');
  result = result.replace(/shadow-md/g, '" style="box-shadow: var(--shadow-md)"');
  
  // 清理多余的class属性
  result = result.replace(/class=""\s+style="/g, 'style="');
  result = result.replace(/class="\s*"/g, '');
  
  return result;
}

// 执行替换
const updatedHtml = replaceColors(html);

// 保存到新文件
const outputPath = path.join(__dirname, 'index-new-colors.html');
fs.writeFileSync(outputPath, updatedHtml, 'utf8');

console.log('✅ 配色系统已应用！');
console.log(`📄 新文件已保存到: ${outputPath}`);
console.log('\n下一步：');
console.log('1. 检查 index-new-colors.html 的效果');
console.log('2. 如果满意，可以替换原文件：');
console.log('   mv index-new-colors.html index.html');