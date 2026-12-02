# Data Privacy

Applications and databases you build must never store confidential personal information.

## Never store
- Social Security numbers and other government ID numbers (passport, driver's license, tax ID).
- Credit or debit card numbers, CVV codes, and card PINs.
- Bank account and routing numbers.
- Health or medical information.
- Plaintext passwords or security question answers.
- Any other information that could be used for identity theft or fraud, or that the user marks as confidential.

This applies to every place data can end up: database tables, files, caches, browser storage (`localStorage`, cookies), logs, error messages, analytics, and backups.

## What to do instead
- **Payments:** use a payment processor's hosted checkout or tokenization so card data never reaches your servers. Store only the processor's token and, if needed, the last 4 digits for display. Adding the processor's library is a new dependency, so ask first (`dependencies-and-licensing.md`).
- **Sign-in:** prefer Google sign-in (`authentication.md`) so the application stores no passwords. If the application must have its own passwords, store only a strong one-way hash (for example, Spring Security's BCrypt or Argon2 password encoder), never the password itself.
- **Identity checks:** if identity must be verified, use a third-party verification service and store only its result or reference ID, not the ID number.
- **Collect only what is needed:** don't add fields for personal information the application doesn't need to work.
- **Logs and errors:** never write personal information to logs or error messages. Mask or leave out such fields.

## If a request needs this data
If the user asks for a feature that would store any of the information above, do not build it as requested. Name this rule, explain the risk in one sentence, and propose one of the alternatives above. Build the storage only if the user explicitly confirms after that, and then still never store CVV codes, card PINs, or plaintext passwords.
