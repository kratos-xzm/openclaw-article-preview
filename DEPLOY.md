# GitHub Pages 部署指南

## 仓库信息
- 本地仓库位置：`C:\Users\xiang\.openclaw\workspace\gh-pages-deploy`
- 建议仓库名称：`openclaw-article-preview`
- GitHub 用户名：xiangzm

## 快速部署步骤

### 1. 在 GitHub 上创建仓库
访问：https://github.com/new
- Repository name: `openclaw-article-preview`
- Description: OpenClaw v2026.3.2 文章预览
- 选择 **Public**
- 不要初始化 README（已本地创建）
- 点击 **Create repository**

### 2. 推送本地仓库到 GitHub

```bash
cd C:\Users\xiang\.openclaw\workspace\gh-pages-deploy
git remote add origin https://github.com/xiangzm/openclaw-article-preview.git
git branch -M main
git push -u origin main
```

### 3. 启用 GitHub Pages

1. 访问仓库设置：`https://github.com/xiangzm/openclaw-article-preview/settings`
2. 左侧菜单点击 **Pages**
3. Source 选择 **Deploy from a branch**
4. Branch 选择 **main** 和 **/(root)**
5. 点击 **Save**

### 4. 访问在线预览

部署完成后（约 1-2 分钟），访问：
**https://xiangzm.github.io/openclaw-article-preview/**

## 文件说明

- `index.html` - 文章 HTML 页面（主文件）
- `README.md` - 仓库说明
- 样式特点：
  - 渐变背景设计
  - 代码高亮（Highlight.js）
  - 响应式布局
  - 表格美化
  - 自定义引用样式

## 本地预览

在部署前，您可以在本地预览效果：

```bash
cd C:\Users\xiang\.openclaw\workspace\gh-pages-deploy
# 使用 Python 启动本地服务器
python -m http.server 8080
# 然后访问 http://localhost:8080
```

或者直接双击 `index.html` 在浏览器中打开。
