# AI Agency Monorepo

A lean monorepo for a one-person AI agency delivering:
- Law firm intake assistant
- Gym/Spa virtual assistant (voice -> booking)
- Real estate listings portal
- Marketing auto-reporting (Meta Ads -> weekly email)

## Structure
```
ai-agency/
  apps/
    law-intake/
    gym-spa-va/
    real-estate-portal/
    marketing-reporting/
  automations/
    n8n/
  supabase/
    migrations/
  docs/
    runbooks/
  .env.example
```

## Quick start
1) Create the folder locally and open in Cursor:
```bash
mkdir -p ~/Projects && cd ~/Projects
unzip ~/Downloads/ai-agency-starter.zip
cd ai-agency
```

2) Initialize git and push to GitHub:
```bash
git init
git add .
git commit -m "chore: scaffold monorepo"
# If you have GitHub CLI:
# gh repo create ai-agency --private --source=. --remote=origin --push
# Or manually:
# git remote add origin git@github.com:<your-username>/ai-agency.git
# git branch -M main
# git push -u origin main
```

3) Supabase: open the SQL editor and run the two migration files in `supabase/migrations`.

4) n8n: import your workflows into `automations/n8n` (JSON exports), set credentials, and copy webhook URLs into your deployed apps.

5) Vercel: connect the repo, add environment variables from `.env.example`, and deploy.

> Never commit real secrets. Use `.env` locally and Vercel/N8N credentials in production.