# Backend Configuration Guide

This document explains how to properly configure the backend service for the AI assistant chat feature.

## Environment Variables

The chatbot feature requires a backend service to provide AI responses. You need to set up the `BACKEND_URL` environment variable to connect to your backend service.

### Local Development

For local development, create or update the `.env` file in the root directory:

```env
BACKEND_URL=https://your-backend-service.com
# OR for local backend development:
# BACKEND_URL=http://localhost:8000
```

### Vercel Deployment

When deploying to Vercel, add the environment variable in the Vercel dashboard:

1. Go to your Vercel project settings
2. Navigate to "Environment Variables"
3. Add a new variable with:
   - Key: `BACKEND_URL`
   - Value: Your backend service URL

## Backend Service Requirements

Your backend service must provide the following endpoint:

- **Endpoint**: `/query`
- **Method**: `POST`
- **Headers**: `Content-Type: application/json`
- **Request Body**:
  ```json
  {
    "query": "user's question",
    "top_k": 5
  }
  ```
- **Response Format**:
  ```json
  {
    "results": [
      {
        "content": "relevant content text"
      }
    ]
  }
  ```

## Development Setup

1. Ensure your backend service is running and accessible
2. Set the `BACKEND_URL` environment variable in your `.env` file
3. Restart your development server (`npm run start`)

## Troubleshooting

### Common Issues

1. **"Failed to connect to the backend service"**:
   - Check that your `BACKEND_URL` is properly set
   - Verify the backend service is running and accessible
   - Ensure CORS headers are properly configured on your backend

2. **CORS Errors**:
   - Make sure your backend allows requests from your frontend domain
   - Check that the `Access-Control-Allow-Origin` header is set correctly

3. **Network Issues**:
   - For HTTPS sites, ensure your backend service is also accessible via HTTPS
   - Check that there are no firewall or network restrictions

### Testing the Connection

You can test your backend connection with a simple curl command:

```bash
curl -X POST [BACKEND_URL]/query \
  -H "Content-Type: application/json" \
  -d '{"query": "test", "top_k": 1}'
```

## Default Behavior

When no backend is configured or the backend is unreachable, the chatbot will display a user-friendly message indicating that the backend service is unavailable. Users will still be able to interact with the chat interface, but will receive informational messages instead of AI responses.