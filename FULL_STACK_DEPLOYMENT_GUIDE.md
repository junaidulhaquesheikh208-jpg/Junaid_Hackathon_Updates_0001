# Full-Stack Deployment Guide: RAG System

This guide provides complete instructions for deploying the full RAG (Retrieval Augmented Generation) system with both backend and frontend components.

## Architecture Overview

- **Backend**: FastAPI application with Qdrant vector database, deployed on Render
- **Frontend**: Docusaurus documentation site with ChatBox UI, deployed on Vercel
- **Database**: Qdrant Cloud for vector storage
- **Integration**: Frontend connects to backend via API calls

## Step 1: Deploy Backend to Render

### Prerequisites
- Qdrant Cloud account and credentials
- (Optional) OpenAI API key if using OpenAI embeddings

### Deployment Steps
1. Make sure you have the following files in the `rag_backend` directory:
   - `main.py` - FastAPI application
   - `requirements.txt` - Python dependencies
   - `Dockerfile` - Container configuration
   - `render.yaml` - Render service configuration

2. Go to [Render.com](https://render.com) and sign in

3. Create a new Web Service:
   - Connect to your GitHub repository containing the rag_backend
   - Or upload the rag_backend directory directly

4. Configure the service:
   - Name: Choose a unique name (e.g., `rag-backend`)
   - Environment: Python
   - Build Command: `pip install -r requirements.txt`
   - Start Command: `uvicorn main:app --host 0.0.0.0 --port $PORT`
   - Root Directory: `rag_backend` (if needed)

5. Set environment variables:
   - `QDRANT_URL`: Your Qdrant Cloud URL
   - `QDRANT_API_KEY`: Your Qdrant API key
   - `OPENAI_API_KEY`: (Optional) Your OpenAI API key

6. Click "Create Web Service"

7. Wait for deployment to complete and note the service URL (e.g., `https://your-service.onrender.com`)

## Step 2: Upload Documents to Backend

Once the backend is deployed, you need to upload your documents:

1. Make sure your backend is running and connected to Qdrant
2. Use the `/upsert` endpoint to upload your documents
3. The documents should be in the same format as before (the .md files from your docs directory)

## Step 3: Deploy Frontend to Vercel

### Prerequisites
- Deployed backend URL from Step 1

### Deployment Steps
1. Make sure you have the following files in the root directory:
   - `build` folder (already created with `npm run build`)
   - `vercel.json` - Vercel configuration
   - All Docusaurus source files

2. Go to [Vercel.com](https://vercel.com) and sign in

3. Create a new Project:
   - Connect to your GitHub repository containing the Docusaurus site
   - Or upload the directory directly

4. Configure the project:
   - Framework: Docusaurus (should be auto-detected)
   - Build Command: `npm run build`
   - Output Directory: `build`
   - Install Command: `npm install`

5. Set environment variables:
   - `REACT_APP_BACKEND_URL`: Set to your backend URL from Step 1
   - Example: `https://your-rag-backend.onrender.com`

6. Click "Deploy"

7. Wait for deployment to complete and note the site URL

## Step 4: Verify Full-Stack Integration

1. Open your deployed frontend site
2. Test the ChatBox functionality by submitting a query
3. Verify responses come from your backend
4. Check browser console for any errors
5. Confirm the chat is connecting to your deployed backend, not localhost

## Environment Variables Summary

### Backend (Render) 
- `QDRANT_URL` - Qdrant Cloud cluster URL
- `QDRANT_API_KEY` - Qdrant API key
- `OPENAI_API_KEY` - (Optional) OpenAI API key

### Frontend (Vercel)
- `REACT_APP_BACKEND_URL` - Backend service URL

## API Endpoints

### Backend Endpoints (at your Render URL):
- `GET /` - Health check
- `POST /query` - Query RAG system (used by frontend)
- `POST /embed` - Generate embeddings
- `POST /upsert` - Add documents to knowledge base

### Frontend (at your Vercel URL):
- Main site with ChatBox on all pages
- ChatBox automatically connects to backend via configured URL

## Troubleshooting

### Backend Issues:
- Ensure Qdrant credentials are correct
- Check Render logs for deployment errors
- Verify the collection was created in Qdrant

### Frontend Issues:
- Confirm `REACT_APP_BACKEND_URL` is set correctly
- Check browser Network tab for API call errors
- Verify the build was created successfully

### Integration Issues:
- Confirm both services are deployed and running
- Test the backend API endpoints directly
- Check for CORS issues (should be handled by configuration)

## Scaling Recommendations

### Render (Backend):
- Free tier: Suitable for development and light usage
- Hobby/Pro tier: For production with consistent availability

### Vercel (Frontend):
- Free tier: Sufficient for most use cases
- Automatically scales with traffic
- Global CDN for fast loading

## Post-Deployment Tasks

1. Set up custom domains if desired
2. Configure SSL certificates (automatic with Vercel/Render)
3. Set up monitoring for both services
4. Create backup strategies for your Qdrant data
5. Document the deployed URLs for team access

## URLs to Save

- Backend API URL: _________________ (your Render URL)
- Frontend Site URL: ________________ (your Vercel URL)
- Qdrant Cloud URL: ________________ (your Qdrant URL)

## Security Considerations

- Keep API keys secure and do not share them
- Use environment variables for sensitive data
- Regularly rotate API keys
- Monitor access logs
- Consider adding API rate limiting in production