# 《计算机控制技术（第3版）》LaTeX 重建

> **最新修正版 [v1.0.3](https://github.com/ai-npee/computer-control-technology-yu-haisheng/releases/tag/v1.0.3)**：已更正信息页 QQ 群邀请链接及二维码，其他内容保持原样。旧 Release 保留。

于海生等编著，机械工业出版社，第3版（2023）。本项目保留原书版权页，是基于原版的可编辑 LaTeX 重建，并非出版社勘订版。

## 下载

整册 PDF 和 SHA256 校验清单在 [v1.0.3 Release](https://github.com/ai-npee/computer-control-technology-yu-haisheng/releases/tag/v1.0.3)，不纳入 Git。成品共 **334 页**：原卷前 7 页、原印 1–325，以及唯一新增的「开源信息与交流」卷前页（物理第 2 页，真封面后）、末尾保留原无号封底。正文原印第 n 页对应 PDF 物理第 n+8 页；物理第 6–8 页是完整目录。正文、公式、书签和图表导航均可用，图表由可编辑 LaTeX/TikZ 绘制，不以扫描页充当底图。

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

### 信息页与原 PDF 保真

默认 Windows 构建从**当前源码**重新编译书稿，也重新编译一张「开源信息与交流」信息页；随后在真封面之后、原扉页之前插入该页。不要求已有 PDF、联网或访问二维码链接。这张独立无号信息页不属于正文，原无号封底仍在全书最后。历史 v1.0.0 与尾插位置的 v1.0.1 依然保留。

本版需要在 XeLaTeX 之外可用的 Python，以及 PyMuPDF、pypdf。例如可在相应 Python 环境运行：

```powershell
python -m pip install PyMuPDF pypdf
.\build.ps1 -OutputRoot .\tmp\local-build
```

信息页的可编辑源位于 `information-page/`，二维码为预先离线生成的 TikZ 矢量模块，不需要联网或二维码生成库。页面的链接路径与二维码仅供读者自行点击或扫码，编译不访问链接。

若要重现“原 v1.0.0 成品 + 新信息页”的处理，而不以另一次正文编译取代历史 PDF，可显式指定已下载的 [v1.0.0 原始 PDF](https://github.com/ai-npee/computer-control-technology-yu-haisheng/releases/download/v1.0.0/computer-control-technology-3e.pdf)：

```powershell
.\build.ps1 -SignedOriginal .\computer-control-technology-3e.pdf -OutputRoot .\tmp\preserve-release
```

这个可选分支会校验原 333 页 PDF 的 SHA256，以增量方式保留旧页对象、原元数据和原页签，并新增信息页。正式 Release 包使用这种保真合成；默认纯源码构建仍能生成同样页面结构。历史成品不放在 Git 中，也不是默认构建的输入。

## 权利

原教材的文字、图表、书名与版权信息归相关权利人。本仓库公开重建成果，不将原教材重新许可，也未声明适用 MIT 等通用许可证。