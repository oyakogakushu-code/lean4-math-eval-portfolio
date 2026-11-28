# Publishing and applying with this portfolio

## 1. First: verify the code

Install Lean's `elan`, extract the ZIP, and run:

```bash
lake update
lake exe cache get
lake build
```

Do not claim a verified build if errors remain. Solve errors, then commit the updated `lake-manifest.json`.

## 2. Create a separate public GitHub repository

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

> I have hands-on experience with Lean 4 mathematical formalization. My public portfolio covers algebraic proof certificates, affine and coordinate geometry, exact finite probability, and counterexample-driven evaluation of invalid proof claims. The repository includes formal theorem statements, reference proofs, version-pinned dependencies, and continuous-integration checks. The initial project draft was AI-assisted; I personally reviewed and validated the code using Lean before publication.

The final sentence must not be used until you have **personally reviewed and successfully built** the project. If you cannot truthfully make that statement, use a more limited description (e.g., "I am currently building and verifying a Lean 4 portfolio").
