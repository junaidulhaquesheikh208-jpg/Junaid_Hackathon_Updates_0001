# Environment Variables Setup for Vercel Deployment

## Required Environment Variables

For the RAG chatbot to work correctly, you need to set the following environment variable in your Vercel deployment:

### VITE_BACKEND_URL
- **Description**: The URL of your RAG backend service
- **Example**: `https://your-rag-backend.vercel.app` or your custom backend URL
- **Required**: Yes

## How to Set Environment Variables on Vercel

1. Go to your Vercel dashboard
2. Select your project
3. Go to Settings → Environment Variables
4. Add the following variable:
   - Key: `VITE_BACKEND_URL`
   - Value: Your backend URL (e.g., `https://your-rag-backend.vercel.app`)

## Local Development

For local development, ensure you have the `.env` file in your project root with:
```
VITE_BACKEND_URL=https://your-rag-backend.vercel.app
```

## Important Notes

- The environment variable will be injected during the build process
- Make sure your backend service is accessible from the internet if deployed on Vercel
- The chatbot component will use this URL to make API calls to your RAG backend