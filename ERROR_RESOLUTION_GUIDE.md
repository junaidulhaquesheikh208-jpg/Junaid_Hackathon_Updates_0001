# Full-Stack RAG System: Error Resolution & Troubleshooting

This document provides comprehensive guidance for identifying and automatically fixing common errors in the deployed RAG system.

## Common Backend (Render) Errors & Fixes

### 1. Application Fails to Start
**Error Messages:**
- "Error during build"
- "Failed to start application"
- "Port binding failed"

**Auto-Fix Steps:**
1. Ensure the start command is: `uvicorn main:app --host 0.0.0.0 --port $PORT`
2. Verify PORT environment variable is used in the application
3. Check requirements.txt for dependency conflicts
4. Review Render logs for specific error details

### 2. Qdrant Connection Issues
**Error Messages:**
- "Could not connect to Qdrant"
- "Authentication failed"
- "Network error"

**Auto-Fix Steps:**
1. Double-check `QDRANT_URL` format (should include https:// and .cloud.qdrant.io)
2. Verify `QDRANT_API_KEY` is correct and still valid
3. Ensure Qdrant Cloud cluster is active and not paused
4. Check that the cluster accepts connections from external services

### 3. Build Failures
**Error Messages:**
- "Build failed"
- "Dependency installation failed"
- "Module not found"

**Auto-Fix Steps:**
1. Verify all required packages are in requirements.txt
2. Check Python version compatibility (use Python 3.8+)
3. Ensure Dockerfile matches Render's Python runtime requirements
4. Try using exact versions in requirements.txt if conflicts occur

### 4. API Endpoints Not Responding
**Error Messages:**
- "503 Service Unavailable"
- "Connection Timeout"
- "Internal Server Error"

**Auto-Fix Steps:**
1. Check Render logs for application errors
2. Verify environment variables are set correctly
3. Test the health endpoint (`/`) to confirm service is running
4. Ensure the application binds to the correct port (use $PORT variable)

## Common Frontend (Vercel) Errors & Fixes

### 1. Build Failures
**Error Messages:**
- "Build failed"
- "Module not found"
- "Dependency installation failed"

**Auto-Fix Steps:**
1. Run `npm run build` locally to identify issues
2. Verify package.json and package-lock.json are in sync
3. Check that all required dependencies are included
4. Ensure Docusaurus configuration is correct

### 2. Environment Variable Not Working
**Error Messages:**
- "API calls failing"
- "Backend URL not configured"
- "CORS errors"

**Auto-Fix Steps:**
1. Verify `REACT_APP_BACKEND_URL` is set in Vercel environment variables
2. Ensure variable is set with correct backend URL
3. Check that variable name starts with `REACT_APP_` prefix
4. Redeploy site after setting environment variable

### 3. ChatBox Not Appearing or Working
**Error Messages:**
- "ChatBox missing from pages"
- "API requests failing"
- "Network errors"

**Auto-Fix Steps:**
1. Verify `src/theme/Layout.js` is correctly implementing ChatBox
2. Ensure `src/components/ChatBox.jsx` has the correct environment variable usage
3. Check browser console for specific error messages
4. Confirm deployed backend URL is accessible

## Cross-Service Integration Errors

### 1. Frontend Cannot Connect to Backend
**Symptoms:**
- Chat queries return errors
- Network tab shows failed API requests
- CORS errors in browser console

**Auto-Fix Steps:**
1. Verify deployed backend URL is correct in Vercel environment variables
2. Test backend API endpoints directly using curl or Postman
3. Confirm backend supports CORS from your frontend domain
4. Check that backend is actively running and not in sleep mode

### 2. Slow Response Times
**Symptoms:**
- Long query response times
- Timeout errors
- Poor user experience

**Auto-Fix Steps:**
1. Check if backend is on free tier (may have sleep behavior)
2. Verify Qdrant Cloud performance is adequate
3. Consider upgrading service tiers for production usage
4. Implement proper error handling and timeout management

### 3. Empty or Irrelevant Responses
**Symptoms:**
- Chat returns "No results found" frequently
- Responses are not contextually relevant
- Documents don't seem to be indexed

**Auto-Fix Steps:**
1. Verify documents were properly uploaded to the backend via `/upsert`
2. Check that documents are in the correct format (text/markdown content)
3. Confirm Qdrant collection contains the expected entries
4. Test the `/query` endpoint directly with sample queries

## Automated Error Detection & Prevention

### Backend Health Checks
1. **Endpoint**: `/` should return a health status
2. **Monitoring**: Regular checks to ensure service is responsive
3. **Alerts**: Log any unexpected application shutdowns

### Frontend API Validation
1. **Connection Test**: Initial connection check to backend on page load
2. **Fallback Handling**: Graceful degradation when backend is unavailable
3. **Error Logging**: Track and categorize API failures

### Environment Configuration Validation
1. **Variable Checks**: Ensure all required environment variables are set
2. **URL Validation**: Verify backend URL format and connectivity
3. **Documentation**: Clear instructions for setting up environment variables

## Performance Optimizations

### Backend Optimizations
1. **Caching**: Implement response caching for repeated queries
2. **Connection Pooling**: Optimize connections to Qdrant
3. **Resource Allocation**: Adjust Render service resources as needed

### Frontend Optimizations
1. **Bundle Size**: Minimize JavaScript bundle size
2. **Caching**: Enable proper HTTP caching headers
3. **Loading States**: Implement proper loading and error states

## Recovery Procedures

### For Backend Failures
1. **Immediate**: Check Render dashboard for deployment status
2. **Diagnosis**: Review logs for specific error messages
3. **Resolution**: Apply fixes as per error type above
4. **Verification**: Test API endpoints directly

### For Frontend Failures
1. **Immediate**: Check Vercel dashboard for deployment status
2. **Diagnosis**: Look for build or runtime errors
3. **Resolution**: Apply fixes as per error type above
4. **Verification**: Test site functionality and API connections

### For Integration Failures
1. **Isolation**: Test backend and frontend separately
2. **Connection**: Verify network connectivity between services
3. **Configuration**: Double-check environment variables
4. **Recovery**: Implement fixes and redeploy as needed

## Monitoring Checklist

- [ ] Backend health endpoint responds successfully
- [ ] Frontend site loads without errors
- [ ] ChatBox appears on all configured pages
- [ ] API calls from frontend to backend are successful
- [ ] Response times are within acceptable limits
- [ ] Environment variables are correctly set on both platforms
- [ ] Error logs are checked regularly
- [ ] Both services are scaling appropriately with usage

## Rollback Procedures

If critical issues arise after deployment:

### For Backend:
1. Revert to a previous working commit if necessary
2. Check that all environment variables remain correct
3. Redeploy with the fixed version

### For Frontend:
1. Roll back to a previous working build if needed
2. Verify that environment variables are still set
3. Redeploy with the fixed version

Remember: Regular monitoring and proactive maintenance will prevent most errors from occurring in the first place.