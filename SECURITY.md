# Security Policy

This policy covers the Quai Network StartOS package: the code in this repository, any patches it
carries, and how it configures and runs go-quai. A vulnerability in go-quai itself belongs
with its upstream project; go-quai publishes no security policy of its own, so report it through
the advisory form at https://github.com/dominant-strategies/go-quai/security rather than in a
public issue.

## Reporting a vulnerability

Report privately, never in a public issue, pull request or discussion. Either of these reaches the
package maintainer:

- Email: awfulwafflemining@gmail.com
- GitHub private vulnerability reporting:
  https://github.com/AwfulWaffleMining/go-quai-startos/security/advisories/new

Include:

- The package version exactly as StartOS shows it, such as `1.2.3:0`.
- What an attacker gains, and what access they need to start.
- Steps to reproduce, ideally from a fresh install.
- Whether you want credit in the release notes, and the name to use.
