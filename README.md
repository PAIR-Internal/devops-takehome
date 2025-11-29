# PAIR DevOps Exercise – Production Release Readiness

Hi 👋 and thanks for taking the time to do this.

This is a short, self-paced exercise focused on **CI/CD and infrastructure-as-code** in a realistic startup scenario.

We expect this to take around **45–60 minutes**. Please don’t spend much longer than that – depth of thinking and clear trade-offs are far more important than completeness.

---

## 1. Scenario (the situation you’re walking into)

You’ve just joined **PAIR** as the first dedicated Senior DevOps Engineer.

PAIR is an AI adoption platform helping large organisations roll out AI safely and effectively. The product is a multi-tenant SaaS running on a major cloud provider, using:

- Backend: Python (FastAPI)
- Frontend: SPA
- Cloud: Azure as primary (but feel free to think in terms of your preferred cloud)
- Infra & DevOps: Terraform, GitHub Actions, containerised app

The team is small: a CTO, two senior product engineers, and one data/AI engineer.

### What just happened

Last week, PAIR had a nasty but short-lived incident:

- A **feature branch push** triggered a deployment that:
  - Deployed directly to **production** without review.
  - Used an image tagged `latest`, so it was hard to know what was running.
- The change broke an endpoint used by a **key enterprise pilot customer**, causing a burst of 5xx errors for about 10 minutes.
- The team rolled back manually by “re-deploying whatever worked before”, but it wasn’t clear which commit or image that was.

Nobody lost their job, but confidence in the release process took a hit.

### What’s coming up

In **two weeks**, PAIR is doing a much bigger rollout for a regulated enterprise customer. Their security team has already raised two concerns after a quick artefact review:

1. **Plaintext secrets** in CI/CD config and Terraform.
2. No clear separation or promotion path between **dev** and **prod** environments.

They’ve asked PAIR to **document and tighten** the deployment process before the go‑live.

### The key stakeholders

- **Mark (CTO)**

  - Cares about **safe, low-drama releases**.
  - Wants prod deployments to be predictable and auditable.
  - Hates slowing the team down with tons of manual steps.

- **Murray (Lead Engineer)**

  - Cares about not having to babysit deployments.
  - Wants **fast iteration in dev**, with easy hotfixes to prod when needed.

- **Amy(PAIR's Key Customer's Enterprise Security Lead)**
  - Cares about **secrets management**, minimal blast radius, and a clean story for auditors.
  - Wants assurance that no random push can silently deploy to prod.

Your job in this exercise is to improve the current setup enough that all three can sleep better.

---

## 2. What we’ve given you

This repo is intentionally simplified and slightly “rough” to reflect a real small startup codebase:

- A **minimal containerised app** under `app/` (you do _not_ need to modify this).
- A **GitHub Actions workflow** at `.github/workflows/app-ci.yml` that:
  - Builds, tests and deploys in a single job.
  - Mixes dev and prod behaviour.
  - Contains a few deliberate warts and risks.
- A **Terraform file** under `infra/` that:
  - Defines separate `dev` and `prod` infra.
  - Duplicates a lot of configuration.
  - Mixes app config and secrets in ways the customer's security team is unhappy with.

There is also a `RESPONSES.md` file for you to fill in.

> **You don’t need any Azure-specific knowledge.**  
> Feel free to answer in terms of “cloud” / “resource” / “secret store” etc. If you know Azure, great – you can be more specific, but it’s not required.

We will not run your Terraform or your pipeline – we’re looking at **structure and reasoning**, not whether everything is syntactically perfect.

---

## 3. What we’d like you to do

Please focus your time on the following three tasks.

### Task 1 – Improve the GitHub Actions workflow (CI/CD)

Open `.github/workflows/app-ci.yml`.

1. **Identify and mitigate the biggest risks** in the current workflow, especially around:

   - What gets deployed to **prod**, and when.
   - How dev vs prod environments are handled.
   - How secrets/credentials are used.

2. Make changes **directly in the YAML file**, addding comments to explain your reasoning.

3. In `RESPONSES.md`, under **“1. CI/CD changes”**, briefly explain:
   - The **top 2–3 issues** you focused on.
   - The concrete changes you made.
   - Any trade-offs.

---

### Task 2 – Improve the Terraform structure (Infra-as-code)

Open `infra/main.tf` (and `variables.tf` if helpful).

1. **Identify structural issues**

2. You do _not_ need to produce fully working modules, but please:

   - Sketch how you would **reduce duplication** (for example, with variables or modules).
   - Show where you’d **draw the line between shared and per-environment config**.
   - Indicate how secrets should be handled instead of in plain Terraform.

3. You can:

   - Make small, concrete edits to `main.tf` and/or
   - Add commented “pseudo-resources” showing the structure you’d move towards.

4. In `RESPONSES.md`, under **“2. Terraform / infra changes”**, briefly summarise:
   - The main structural changes you’d make.
   - How they help with safety, maintainability, or rollout to new environments.

Again, don’t try to make everything perfect – show us the **direction** you’d take and the trade-offs you’d make in the time available.

---

### Task 3 – Summarise your decisions for the stakeholders

In `RESPONSES.md`, under **“3. Trade-offs and stakeholder view”**, please answer in bullet points:

1. **For Mark (CTO):**

   - How is the prod deployment process safer and more predictable after your changes?
   - What (if anything) did you deliberately _not_ do yet because of time/complexity?

2. **For Amy (Security Lead):**

   - How are secrets handled after your changes?
   - What evidence or documentation would you show to reassure them before go‑live?

3. **For Murray (Lead Engineer):**
   - How does your proposal balance speed vs safety?
   - What would a “typical” dev → prod change look like now?

---

## 4. Timeboxing and expectations

- Aim for **45–60 minutes** of focused work.
- It’s **absolutely fine** not to finish everything or to leave some “TODOs” with an explanation.
- Use any tools you like (including AI) but:
  - Please make sure you understand and can explain your own changes.
  - In the interview we will ask you to walk through your reasoning.

We’re not judging you on access to specific cloud features or memorised syntax – we’re looking for **judgement, structure and pragmatism**.

---

## 5. How to submit

Please push the updated repo with your changes to a new Git repository hosted on your own Github profile, and send us a link

Make sure your changes to:

- `.github/workflows/app-ci.yml`
- `infra/`
- `RESPONSES.md`

are included.

Thanks again for taking the time – we’re looking forward to reading your approach.
