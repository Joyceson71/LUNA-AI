# Luna for Windows

Double-click **Luna.cmd**. Requires Windows PowerShell, Python 3.10+ and Ollama with an installed Qwen model. No pip packages or API keys are required. The launcher checks Ollama and attempts to start it if needed. On the first chat Luna prefers qwen3:8b. Set LUNA_MODEL to select a different installed local tag.

Run Install-Startup.ps1 in PowerShell once to open the console when you sign in. Remove Luna.lnk from shell:startup to disable it. Keep the project folder in the same location after installing the shortcut. Luna uses an installed Windows female speech voice. Use /voice off to mute.

## Try it

- Type `remember that I use Python 3.12`, then `/recall Python`.
- Type `add task finish the README`, `list my tasks`, then `complete task 1`.
- Choose a project with `/workspace C:\Projects\my-app`.
- Use `/review main.py | find bugs` or `/edit main.py | handle missing input`. Review the displayed diff before saving.
- Use `/run git status --short`, then ask Luna to explain the output. Commands run with your Windows user permissions.
- Use `/open https://example.org` to launch your browser or `/page https://example.org | summarize` to analyze a public page excerpt. Page analysis reads downloaded HTML. Browser cookies, logged-in tabs and JavaScript-rendered content are outside its view.

Notes, tasks, voice preference and chat history persist in %LOCALAPPDATA%\Luna\memory.sqlite3. Recent notes, open tasks and recent turns accompany chat requests. The full database stays on disk. Code review splits larger files into sections. File edits use a bounded single request. The assistant reports oversized or incomplete answers before offering to write a file. An installed model still has a finite context window.

For diagnostics, run `ollama list` and `ollama run qwen3:8b` in PowerShell. Local commands keep working while Ollama is unavailable.
