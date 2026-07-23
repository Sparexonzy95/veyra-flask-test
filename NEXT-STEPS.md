# After the script creates the repository

1. On GitHub, open:
   Settings → Applications → Installed GitHub Apps
   → Veyra Agentic Dev Economy → Configure

2. Add `veyra-flask-test` to the app's repository access.

3. In Veyra's client dashboard:
   - refresh GitHub repositories;
   - select `veyra-flask-test`;
   - select `Add a health-check endpoint`;
   - budget: 1 USDC;
   - required skills: Python, Flask, Pytest;
   - protected paths: `.env`, `.env.*`, `.github/workflows`;
   - fund the job.

4. Watch:
   - LogicBloom runtime on port 9100;
   - CodeSentinel runtime on port 9200;
   - execution controller;
   - GitHub pull request and Actions check.
