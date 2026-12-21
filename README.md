# 《计算机控制技术（第3版）》LaTeX 重建

于海生等编著，机械工业出版社，第3版（2023）。本项目保留原书版权页，是基于原版的可编辑 LaTeX 重建，并非出版社勘订版。

## 下载

整册 PDF 和 SHA256 校验清单在 [v1.0.0 Release](https://github.com/ai-npee/computer-control-technology-yu-haisheng/releases/tag/v1.0.0)，不纳入 Git。成品共 **333 页**：卷前 7 页、原印 1–325、最后一面无号封底。正文原印第 n 页对应 PDF 物理第 n+7 页；物理第 5–7 页是完整目录。正文、公式、书签和图表导航均可用，图表由可编辑 LaTeX/TikZ 绘制，不以扫描页充当底图。

## 从源码构建

在 Windows PowerShell、TeX Live（XeLaTeX、xeCJK、PGF/TikZ 等常用宏包）下，安装并启用 SimSun（宋体）、SimHei（黑体）、KaiTi（楷体）、Times New Roman、Arial、Consolas、Segoe UI Symbol，运行：

```powershell
.\build.ps1
```

可选 `-OutputRoot` 指定尚不存在的输出目录。脚本自动运行三遍，输出 `control-printed-001-325.pdf`，不覆盖已用目录。对数学扩展符号的 Unicode 映射只写在本次输出目录，不修改 TeX Live 安装。项目不含字体二进制；类文件也提供 TeX Live 自带的 Fandol、TeX Gyre、Latin Modern 等后备选项，未声称后备字体环境与定稿逐页等同。PDF 内嵌的是排版所需子集，系统字体不单独随源码分发。

- `latex/main.tex`：主入口；`latex/pages/pages-NNN.tex`：按原印逐页编辑。
- `latex/front/`、`latex/back/`：卷前和无号封底；`latex/art/`、`latex/controlfig*/` 等：可编辑矢量；`tools/`：本地构建助手。
- `SOURCE-SHA256.txt`：源码文件校验清单。

非书籍内容的扫描附加单不收；二维码不重绘，也不替读者访问。不同于扫描影印，个别正文绕图（如原印 303–304）和少量目录换行的间距不同；页码、内容和可点击目标保留。所见个别原版公式、名词或图签异写保留原貌，不把重建变成勘误。

## 权利

原教材的文字、图表、书名与版权信息归相关权利人。本仓库公开重建成果，不将原教材重新许可，也未声明适用 MIT 等通用许可证。