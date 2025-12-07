# Deployment Verification Guide

## Post-Deployment Testing

After deploying both the frontend to Vercel and backend to Render/Railway, follow these steps to verify everything works:

### 1. Frontend Site Verification
1. Access your Vercel-deployed site URL
2. Navigate through different pages to verify all content loads correctly
3. Check that the ChatBox appears on all pages (except the home page if configured that way)
4. Verify that all navigation links work properly

### 2. Backend API Verification
1. Test your deployed backend directly by making a manual API call:
   - URL: `https://your-backend-app.onrender.com/query` (or your Railway URL)
   - Method: POST
   - Body: `{"query": "test", "top_k": 1}`
   - Expected: Should return a JSON response with results

### 3. Integration Test
1. On your deployed frontend site, open the ChatBox
2. Enter a query like "What is Physical AI?" or refer to content from your book
3. Submit the query and wait for the response
4. Verify you receive a relevant response from the RAG system
5. Check browser console for any API errors

### 4. Common Issues and Solutions

#### API Connection Issues
- Make sure the `REACT_APP_BACKEND_URL` environment variable is set correctly in Vercel
- Verify your backend is accessible via the public URL
- Check that CORS is properly configured on the backend

#### Empty Responses
- Verify that documents are properly indexed in Qdrant
- Check that the embeddings were uploaded successfully
- Test the `/query` endpoint directly on the backend

#### Frontend Errors
- Ensure the site was built with `npm run build` before deployment
- Check that all Docusaurus configuration paths are correct
- Verify static assets are loading properly

### 5. Performance Testing 
- Test with multiple queries to make sure the backend responds reliably
- Verify the chat interface handles loading states properly
- Check that the interface is responsive and user-friendly

### 6. Troubleshooting Steps
If issues arise:
1. Check the Vercel dashboard for frontend deployment logs
2. Check the Render/Railway dashboard for backend deployment logs
3. Open browser developer tools and check the Network tab for API errors
4. Verify environment variables are set correctly in both platforms
5. Confirm Qdrant Cloud is accessible and credentials are correct
6. Ensure the documents were properly indexed in the backend

### 7. Final Checklist
- [ ] Vercel frontend site loads without errors
- [ ] Render/Railway backend is accessible and responding
- [ ] ChatBox appears on frontend pages 
- [ ] API calls from frontend to backend are successful
- [ ] RAG responses are relevant and helpful
- [ ] All site navigation works properly
- [ ] Static assets (images, CSS) load correctly

Once all these tests pass, your deployment is successful!