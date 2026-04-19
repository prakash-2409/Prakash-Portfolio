# Cloudflare Pages Deployment Guide

## Overview
Your portfolio is configured to deploy on **Cloudflare Pages** with:
- **Frontend**: React app (Vite)
- **Backend**: Cloudflare Pages Functions
- **Database**: Cloudflare D1 (SQLite)

## Step 1: Install Wrangler CLI
```bash
npm install -g wrangler
```

## Step 2: Login to Cloudflare
```bash
wrangler login
```

## Step 3: Create D1 Database
```bash
# Create the database
wrangler d1 create portfolio-blog

# Note the database_id returned and update wrangler.toml
```

## Step 4: Update wrangler.toml
Replace `YOUR_DATABASE_ID` in `wrangler.toml` with the actual database ID from Step 3.

## Step 5: Initialize Database Schema
```bash
wrangler d1 execute portfolio-blog --local --file=./schema.sql
wrangler d1 execute portfolio-blog --file=./schema.sql
```

## Step 6: Build the Project
```bash
npm run build
```

## Step 7: Deploy to Cloudflare Pages
### Option A: Using Git (Recommended)
1. Push your code to GitHub
2. Go to [Cloudflare Dashboard](https://dash.cloudflare.com/)
3. Navigate to **Pages** > **Create a project**
4. Connect your GitHub repository
5. Configure build settings:
   - **Build command**: `npm run build`
   - **Build output directory**: `dist`
   - **Root directory**: `react-portfolio`
6. Add environment variable:
   - `ADMIN_PASSWORD`: Your admin password (default: `prakash2409`)
7. Click **Save and Deploy**

### Option B: Direct Deploy
```bash
wrangler pages deploy dist
```

## Step 8: Set up Custom Domain (Optional)
1. In Cloudflare Pages dashboard, go to your project
2. Click **Custom domains**
3. Add your domain (e.g., `prakash.dev`)
4. Follow DNS configuration instructions

## Admin Access
After deployment, access your admin panel at:
- `https://your-domain.pages.dev/admin`
- Password: `prakash2409` (or your custom ADMIN_PASSWORD)

## API Endpoints
- `GET /api/posts` - Get all published posts
- `GET /api/posts/:slug` - Get single post
- `POST /api/posts` - Create post (requires auth)
- `PUT /api/posts/:slug` - Update post (requires auth)
- `DELETE /api/posts/:slug` - Delete post (requires auth)
- `GET /api/admin/posts` - Get all posts including drafts (requires auth)

## Environment Variables
Set these in Cloudflare Pages dashboard:
- `ADMIN_PASSWORD` - Password for admin authentication

## Local Development
```bash
# Start development server
npm run dev

# Test with Wrangler (includes D1)
wrangler pages dev dist
```

## Troubleshooting

### Database not found
Make sure you've created the D1 database and updated the `database_id` in `wrangler.toml`.

### API returns 500
Check the database schema is applied correctly.

### Auth failing
Verify the `ADMIN_PASSWORD` environment variable is set correctly.
