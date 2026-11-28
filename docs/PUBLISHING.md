# Publishing and applying with this portfolio

## 1. Verify the code

The repository is public, and GitHub Actions run #7 passed at commit `90e07d3` on 2026-11-28. The following steps are retained for reproducing the build locally or publishing a fresh copy.

Install Lean's `elan`, extract the ZIP, and run:

```bash
lake update
lake exe cache get
lake build
```

Do not claim a verified build if errors remain. Solve errors, then commit the updated `lake-manifest.json`.

## 2. Create a separate public GitHub repository (for a fresh copy)

Use a separate repository named `lean4-math-eval-portfolio`. Do **not** copy files into an unrelated application repository.

From the parent folder containing this project:

```bash
cd lean4-math-eval-portfolio
git init
git add .
git commit -m "Initial Lean 4 mathematical formalization portfolio"
git branch -M main
git remote add origin https://github.com/YOUR_GITHUB_USERNAME/lean4-math-eval-portfolio.git
git push -u origin main
```

Create the **empty** public repository on GitHub before `git push`. Replace `YOUR_GITHUB_USERNAME` with your actual login. If GitHub requires an authentication step, follow the GitHub CLI or credential manager instructions.

The included `.github/workflows/lean.yml` triggers a CI build automatically. Inspect the Actions tab until the build is green; resolve any errors before advertising it as a machine-checked portfolio.

## 3. Improve the evidence

- Add a concise 2–3 minute README walkthrough of two sophisticated theorems you personally understand.
- Create one new Lean theorem independently and explain your formalization choices.
- Commit the build-tested `lake-manifest.json`, and tag a version.
- If appropriate, contribute a small reviewed improvement to mathlib separately.

## 4. Application description (use only when accurate)

> I have explored Lean 4 as a personal interest. My public AI-assisted portfolio contains 77 theorem declarations covering algebra, affine functions, coordinate geometry, exact finite probability, and counterexample-driven proof auditing. The library passed GitHub Actions using Lean 4 and Mathlib v4.35.0. I distinguish automated compilation from mathematical specification review and independent authorship.

Do not claim personal implementation, independent proof review, professional Lean experience, or a local build unless you have actually completed those activities. Explain your own contributions accurately during the interview.
