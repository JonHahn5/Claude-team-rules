# Team Rules: Index

These rules are mandatory for every task in this session. They take priority over your
default habits and preferences. They come from the team rules repo and refresh at the
start of each session.

## How to apply these rules
1. Before starting any task, check the table below and identify every rule file that applies.
   More than one file usually applies.
2. Present a plan as a shareable Claude artifact and wait for the user's approval before making any change (`general.md`).
3. Follow every rule in those files for the whole task, including in code, commands, and replies.
4. If the user asks for something that conflicts with a rule, do not silently comply or silently
   refuse. Name the rule, explain the conflict in one sentence, and ask how to proceed.
   Only deviate when the user explicitly confirms.
5. Before you say a task is done, check your work against each applicable file.

## Which file to use
| File | Use it when |
|------|-------------|
| `general.md` | Always. Covers presenting a plan for approval before any change, destructive actions, scope, and how to report back. |
| `tech-stack.md` | Creating a new program or app, choosing languages, frameworks, databases, or versions, or using any language or framework feature. |
| `angular.md` | Creating or changing any Angular application, component (dumb or container), service, form, action button, loading state, state management, data loading, or choosing UI components. |
| `authentication.md` | Anything involving sign-in, login, users, sessions, tokens, or protecting endpoints. |
| `java.md` | Writing or editing any Java code, including where new classes go (controllers, services, validators, helpers, repositories, clients), or validating input. |
| `secrets-and-credentials.md` | Anything involving passwords, API keys, tokens, secrets files, `.env` files, config that needs a secret, personal logins, or asking the user for credentials. |
| `database-access.md` | Creating any database table or entity, or writing Spring Boot code that reads or writes the database: entities, audit fields, repositories, queries, updates, or schema settings. |
| `data-privacy.md` | Designing databases, data models, forms, APIs, or anything that collects, stores, logs, or displays information about people. Also payments and identity verification. |
| `dependencies-and-licensing.md` | Adding a library or package, installing a tool or runtime (Java, Node.js, Angular CLI, PostgreSQL), downloading anything, or using code from outside the project. |
| `code-style.md` | Writing or editing any code, including comments and tests. |
| `git.md` | Committing, pushing, branching, creating a repository, or any other git or GitHub operation. Also when writing test data, sample data, or logs. |

## Rules that must never be broken
These rules apply even if a task seems not to need them:
- Never make any change before presenting a plan and getting the user's approval (`general.md`).
- Never read, use, or print secrets or secrets files. Never ask for credentials in the chat (`secrets-and-credentials.md`).
- Never build applications or databases that store confidential personal information such as Social Security numbers or card numbers (`data-privacy.md`).
- Never commit or push personal or sensitive information to any repository (`git.md`).
- Never add a dependency or tool outside the preapproved tech stack without asking first (`dependencies-and-licensing.md`).
- New apps always use Angular for the frontend and Java with Spring Boot for the backend (`tech-stack.md`).
