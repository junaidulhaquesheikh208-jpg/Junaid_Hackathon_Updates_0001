# Deployment Instructions

## Backend Deployment to Render

1. Go to https://dashboard.render.com and sign in/create an account
2. Click "New +" → "Web Service"
3. Connect your GitHub repository, or upload the code manually
4. Set the root directory to `rag_backend`
5. Select Python runtime
6. Use the existing `render.yaml` configuration:
   - Build command: `pip install -r requirements.txt`
   - Start command: `uvicorn main:app --host 0.0.0.0 --port $PORT`
7. Add the required environment variables:
   - QDRANT_URL
   - QDRANT_API_KEY
   - OPENAI_API_KEY (optional)

## Frontend Deployment to Vercel

1. Run `vercel login` in your terminal
2. Complete the authentication process in your browser
3. Navigate to the project root directory
4. Run `vercel --prod --yes`
5. The deployment URL will be displayed in the terminal

## RAG System Verification

After both deployments:

1. Visit the frontend URL
2. Test the chatbot functionality
3. Verify it connects to the backend API
4. Confirm the RAG system retrieves and responds with textbook knowledge

## YouTube Demo Script

Here's a YouTube demo script using both deployment URLs:

• **HOOK**: "Build your own AI-powered robotics textbook with interactive chatbot - all in 90 seconds!"

• **BOOK OVERVIEW**: "Physical AI & Humanoid Robotics for Everyone - Complete guide from robotics basics to advanced AI concepts, perfect for beginners in 2026."

• **MODULES SHOWCASE**: "15 comprehensive modules covering robot anatomy, computer vision, AI integration, and hands-on projects with real code examples."

• **RAG CHATBOT DEMO**: "Ask anything about robotics - our RAG system retrieves textbook knowledge and responds intelligently using local embeddings."

• **LIVE DEMO**: "Frontend: [YOUR_VERCEL_URL] | Backend: [YOUR_RENDER_URL] - Fully deployed, interactive learning experience at your fingertips."

• **TECH STACK**: "Built with Docusaurus, FastAPI, Qdrant vector database, and Sentence Transformers for offline-capable AI responses."

• **CTA**: "Clone, customize, and deploy your own AI textbook. Star the repo and start building the future of education!"