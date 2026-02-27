---
name: solidity-security
description: >
  Smart contract security audit using Slither MCP for automated static analysis
  and manual vulnerability patterns. Use when asked to audit, review, or check
  the security of Solidity contracts, or when performing a pre-deploy security
  review.
---

# Smart Contract Security Audit

Combine Slither's automated static analysis (via MCP) with manual vulnerability pattern review to produce a comprehensive audit report.

## Step 1: MCP Prerequisite Check

Check if Slither MCP tools are available. Look for these tools: `list_contracts`, `run_detectors`, `list_functions`, `get_function_source`, `get_call_graph`.

**If tools are NOT available**, run the setup script and stop:

```bash
bash <skill-path>/scripts/setup-slither-mcp.sh
```

Tell the user to restart Claude Code, then invoke the skill again. Do NOT proceed without the tools.

**If tools ARE available**, continue to Step 2.

## Step 2: Automated Analysis (Slither MCP)

Run Slither's static analysis tools in this order:

1. **`list_contracts`** — enumerate all contracts in the project
2. **`run_detectors`** — run all detectors, collect findings by severity (high/medium/low/info) and confidence
3. **`list_functions`** + **`get_function_source`** — inspect source of any flagged functions
4. **`get_call_graph`** — trace call relationships for complex interactions

Filter results: prioritize high-severity + high-confidence findings first.

## Step 3: Manual Review

Read `<skill-path>/references/security-patterns.md` for the full vulnerability pattern reference.

Cross-check Slither's automated findings against the manual patterns:
- Are there vulnerabilities Slither missed? (oracle manipulation, business logic, incentive design)
- Do Slither's findings match known patterns? Add context and recommended fixes.
- Run through the **pre-deploy security checklist** in the patterns file.

## Step 4: Audit Report

Present findings in this format:

### Summary Table

| Severity | Detector / Pattern | Description | Location |
|----------|-------------------|-------------|----------|
| Critical | reentrancy-eth | State update after external call | `Contract.sol:42` |
| High | ... | ... | ... |

### Detailed Findings

For each critical or high finding:
1. **Code snippet** — the vulnerable code
2. **Explanation** — why it's vulnerable
3. **Recommended fix** — concrete code change

### Pre-Deploy Checklist

Show pass/fail status for each item in the checklist from `references/security-patterns.md`.

### Risk Assessment

Overall risk rating (Critical / High / Medium / Low) with justification.
