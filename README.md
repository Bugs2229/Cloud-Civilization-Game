# Asteria · AWS Infrastructure and Terraform Fundamentals

Build a cloud civilization while learning how its infrastructure works. Module 1 covers identity, a VS Code style workshop, GitHub, an Obsidian vault, EC2/SSM, public/private networking, Auto Scaling and private PostgreSQL.

Open this repository folder as **Asteria-Vault** in Obsidian and VS Code. The Terraform root modules are missions/05, missions/06 and missions/07. Read each mission README before using real AWS. Real resources incur charges. The game runs a simulation and does not deploy these resources.

Clone with: git clone https://github.com/Bugs2229/Cloud-Civilization-Game.git Asteria-Vault

In the real workflow, edit source in VS Code, record decisions in Markdown, review git status/diff, commit and push. For a browser editor, open https://vscode.dev/github/Bugs2229/Cloud-Civilization-Game. Browser-only VS Code cannot run Terraform; use desktop VS Code or a separately configured Codespace/runtime. A Codespace may incur charges and needs its own authenticated AWS session.

Mission 5 builds a public static EC2 website and SSM access. Mission 6 rebuilds a two-zone VPC with public/private subnets, ALB and Auto Scaling. Mission 7 repeats the setup with private RDS PostgreSQL, private service endpoints and a NAT/EIP/IGW path. Each lab is designed for two build/test/save/destroy cycles; keep source and state throughout. No automatic apply workflow is installed.

Terraform state stays outside the vault in the local backend. Credentials stay in local AWS configuration or a temporary session. Never commit keys, passwords, state or saved plans. Commit .terraform.lock.hcl after a real init. Obsidian is a local folder-based note app; GitHub is the remote source copy, not a substitute for the local folder or a complete backup strategy.

Templates are educational references, not production architecture. Configure HTTPS, least-privilege application users, managed state, budgets, monitoring, backups and resilience for real workloads. Module 1 covers core services; later phases can add more AWS services as the civilization develops.
