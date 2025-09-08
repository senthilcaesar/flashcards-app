# Supabase Setup Guide for Flashcards App

## Step 1: Create Supabase Project

1. Go to [supabase.com](https://supabase.com) and sign up/sign in
2. Click "New Project"
3. Choose your organization
4. Fill in project details:
   - **Name**: `flashcards-app` (or your preferred name)
   - **Database Password**: Generate a secure password
   - **Region**: Choose closest to your users
5. Click "Create new project"
6. Wait for the project to initialize (~2 minutes)

## Step 2: Set Up Database Schema

1. In your Supabase dashboard, go to the **SQL Editor**
2. Click "New Query"
3. Copy and paste the entire contents of `supabase-schema.sql`
4. Click "Run" to execute the SQL commands

This will create:
- ✅ `flashcards` table with proper structure
- ✅ Row Level Security (RLS) policies
- ✅ Database indexes for performance
- ✅ Auto-updating timestamps

## Step 3: Get Your Project Credentials

1. In your Supabase dashboard, go to **Settings** → **API**
2. Copy these values:
   - **Project URL** (looks like: `https://xxxxxxxxxxxxx.supabase.co`)
   - **Anon public key** (starts with `eyJhbGciOiJIUzI1NI...`)

## Step 4: Configure Your App

1. Open `index-supabase.html`
2. Find these lines around line 318:
   ```javascript
   const SUPABASE_URL = 'YOUR_SUPABASE_URL';
   const SUPABASE_ANON_KEY = 'YOUR_SUPABASE_ANON_KEY';
   ```
3. Replace with your actual credentials:
   ```javascript
   const SUPABASE_URL = 'https://xxxxxxxxxxxxx.supabase.co';
   const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NI...';
   ```

## Step 5: Enable Authentication

1. In Supabase dashboard, go to **Authentication** → **Settings**
2. Configure these settings:
   - **Site URL**: Your app's URL (e.g., `https://yourdomain.com`)
   - **Redirect URLs**: Add your app's URL
   - **Email Auth**: Enabled (default)
   - **Confirm email**: Enabled (recommended)

## Step 6: Test Your Setup

1. Open `index-supabase.html` in your browser
2. Try signing up with a test email
3. Check your email for confirmation link (if email confirmation is enabled)
4. Sign in and create a few flashcards
5. Verify cards are saved by refreshing the page

## Step 7: Deploy Your App

### Option 1: Static Hosting (Recommended)
- **Netlify**: Drag and drop `index-supabase.html`
- **Vercel**: Deploy from GitHub
- **GitHub Pages**: Rename file to `index.html` and push

### Option 2: Traditional Web Hosting
- Upload `index-supabase.html` to your web server
- Rename to `index.html` if needed

## Features Included

✅ **User Authentication**: Sign up, sign in, sign out
✅ **Data Security**: Row-level security ensures users only see their own cards
✅ **Real-time Updates**: Changes are immediately saved to database
✅ **Data Migration**: Existing localStorage data can be imported
✅ **Export/Import**: JSON backup functionality
✅ **Responsive Design**: Works on all devices
✅ **Accessibility**: Full keyboard navigation and screen reader support

## Database Schema Overview

```sql
flashcards table:
- id (UUID, primary key)
- user_id (UUID, foreign key to auth.users)
- front (TEXT, question/term)
- back (TEXT, answer/definition)  
- created_at (TIMESTAMP)
- updated_at (TIMESTAMP)
```

## Security Features

- **Row Level Security**: Users can only access their own flashcards
- **Authentication Required**: All database operations require user login
- **Secure by Default**: Supabase handles password hashing and JWT tokens
- **API Keys**: Public anon key is safe for client-side use

## Cost Considerations

Supabase Free Tier includes:
- Up to 50,000 monthly active users
- 500MB database storage
- 1GB file storage
- 2GB bandwidth

This is plenty for most flashcard applications!

## Troubleshooting

### Common Issues:

1. **"Failed to save card" error**
   - Check browser console for detailed error
   - Verify your Supabase URL and key are correct
   - Ensure RLS policies are set up correctly

2. **Authentication not working**
   - Check Site URL in Supabase Auth settings
   - Verify email confirmation settings

3. **Cards not loading**
   - Check browser network tab for API errors
   - Verify user is properly authenticated

### Getting Help:
- Supabase Documentation: [docs.supabase.com](https://docs.supabase.com)
- Supabase Discord: [discord.supabase.com](https://discord.supabase.com)

## Next Steps

Once your basic setup is working, consider:
- Setting up custom email templates
- Adding social auth (Google, GitHub, etc.)
- Implementing real-time collaboration features
- Adding flashcard categories/tags
- Building a mobile app with React Native
