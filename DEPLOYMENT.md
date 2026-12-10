# Portfolio deployment

This portfolio is a static HTML site. The Docker image serves it with unprivileged NGINX; Cloudflare Pages serves `index.html`, `_headers`, your profile photo, and your resume from the workflow's `dist/` folder. These files are public in the repository and on the website.

## Run locally with Docker

```powershell
docker build -t muhammad-ahmad-portfolio .
docker run --rm --name portfolio -p 8080:8080 muhammad-ahmad-portfolio
```

Open `http://localhost:8080`. The container runs as an unprivileged user on port `8080` and exposes `/healthz` for container health monitoring.

## GitHub Actions delivery

The workflow at `.github/workflows/portfolio.yml` builds the container for pull requests and pushes to `main`. On pushes to `main`, it deploys the static site and its public photo and resume to Cloudflare Pages using Wrangler Direct Upload.

Create a Cloudflare Pages **Direct Upload** project named `muhammad-ahmad-portfolio` before running the workflow. If that name is unavailable or you choose another name, set the GitHub Actions repository variable `CLOUDFLARE_PAGES_PROJECT` to the exact project name. Cloudflare assigns the `pages.dev` address; you can attach your existing Namecheap domain after the first deployment.

Add these under the GitHub repository's **Settings → Secrets and variables → Actions**:

- Secret `CLOUDFLARE_API_TOKEN` with Cloudflare Pages edit permission.
- Secret `CLOUDFLARE_ACCOUNT_ID` with the account ID that owns the Pages project.
- Optional variable `CLOUDFLARE_PAGES_PROJECT` if your project name differs from the default.

After the secrets are configured, pushing to `main` runs the production deployment. Cloudflare Pages serves the static site; it does not run the Docker container. Use the container when you want to run the portfolio on a Docker host.

## Connect a Namecheap domain without buying another domain

The domain stays registered at Namecheap. Cloudflare's Free DNS is enough to connect it to Pages.

For the root domain (for example, `example.com`), add the domain to your Cloudflare Free account, review the DNS records Cloudflare imports, then copy the two assigned Cloudflare nameservers. At Namecheap, open **Domain List → Manage → Nameservers → Custom DNS** and enter those exact nameservers. If you use domain email, confirm its MX and TXT records are present in Cloudflare before switching. Once Cloudflare marks the domain active, add it in **Workers & Pages → your Pages project → Custom domains**.

If you want to keep DNS at Namecheap, use a subdomain such as `www.example.com`: first add it under the Pages project's **Custom domains**, then create the CNAME record Namecheap's DNS page requests, pointing to your assigned `pages.dev` address. This option does not require changing nameservers.
