# Builder setup

Secure AWS root with MFA and recovery controls. Use a scoped work identity; prefer temporary federation. Practice creating an IAM user without granting blanket administrator privileges. An administrator must prepare permissions and narrowly scoped PassRole for the lab.

Install VS Code, Terraform CLI, AWS CLI and Git. Configure the named asteria profile locally. Never place secret values in the provider block, game, repository or vault. A HashiCorp cloud account is optional for local CLI work.

Open this same repository folder in VS Code and as an Obsidian vault. Edit HCL in VS Code and Markdown in Obsidian. Push reviewed source with Git for an off-device copy.
