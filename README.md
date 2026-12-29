# 纸间 · PaperLens

在本机浏览器中阅读论文。上传可复制文字的 PDF，或输入完整标题、DOI 查找开放全文。解读以中文呈现，保留原文插图和 PDF 页码，按作者的实际架构、并行模块和实验设计组织讲解。

## 启动

安装 Python 3.11 或更高版本。Windows 用户可以直接双击 `启动纸间.cmd`，首次缺少依赖时会在项目内创建虚拟环境并安装。

也可以手动启动。先进入仓库目录，再执行以下命令。

```bash
python -m venv .venv
# Windows PowerShell
.\.venv\Scripts\Activate.ps1
# macOS 或 Linux 使用 source .venv/bin/activate
python -m pip install -r requirements.txt
python reader.py
```

浏览器会打开 [本机阅读页](http://127.0.0.1:18761/)。在运行服务的终端按 Ctrl+C 可停止服务。

## 设置模型

点击右上角「设置」，选择要配置的模型，填写 Base URL 和 API Key，保存后回到首页选择该模型。只需配置要使用的模型。请先确认供应商支持指定的模型 ID、图片输入和对应接口。

| 选项 | 模型 ID | 接口 | 推理强度 |
| --- | --- | --- | --- |
| GPT-6.3 Astra | `gpt-6.3-astra` | Responses API，需支持流式输出 | medium |
| DeepSeek Flash | `deepseek-flash` | Chat Completions API | high |

Base URL 应包含供应商要求的版本前缀，例如 `https://example.com/v1`。程序会自动追加 `/responses` 或 `/chat/completions`。两个模型独立保存配置。更换地址时需要同时填写对应的密钥。页面只显示配置状态，无法读回已保存的密钥。

也可以在启动前设置环境变量。GPT 使用 `OPENAI_BASE_URL` 和 `GPT_ASTRA_API_KEY`（或 `OPENAI_API_KEY`），DeepSeek 使用 `DEEPSEEK_BASE_URL` 和 `DEEPSEEK_API_KEY`。网页保存的配置优先。点击「清除密钥」会移除本地保存的密钥并停用该模型的环境密钥，不会撤销服务商签发的密钥。

## 数据与限制

- 服务只监听本机。网页填写的密钥以明文保存在项目目录的 `settings.local.json`。请勿共享此文件。论文与解读保存在 `library/`，这两处均由 Git 忽略。
- 解析会将论文正文和选中的 PDF 页发送至所选接口，并产生相应费用。只使用可信服务和允许提交的论文。标题、DOI 或研究关键词会用于 OpenAlex、Crossref、arXiv 等公开检索。
- 标题可能匹配同名论文，使用前请核对原文。无法取得全文时请上传 PDF。扫描件需先做 OCR。超长论文会节选首尾，自动定位插图可能有偏差。
- 领域前沿基于解析时近 18 个月的检索样本。模型可能误读论文，请通过原文页码和文献链接核对重要结论。

界面使用 Inter 字体，授权信息见 [Inter-LICENSE.txt](Inter-LICENSE.txt)。
