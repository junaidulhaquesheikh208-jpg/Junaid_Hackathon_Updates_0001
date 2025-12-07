# Step-by-Step Hackathon Guide

## Phase 1: Preparation (0-2 Hours)
1.  **Environment Setup**: Ensure Node.js, Python, and VS Code are installed.
2.  **Clone/Init**: Clone the repository or initialize the Docusaurus project.
    ```bash
    npx create-docusaurus@latest robotics-textbook classic --typescript
    ```
3.  **Plan**: Review the `project_plan.md` and `spec_and_tasks.md`.

## Phase 2: Content Sprint (2-12 Hours)
1.  **Structure**: Create the folder structure in `docs/` as per the Sidebar plan.
2.  **Drafting**: Use AI (Claude/Gemini) to generate draft content for each chapter.
    *   *Prompt Tip*: "Write a detailed introduction to Forward Kinematics for a robotics textbook, including mathematical formulas and Python code examples."
3.  **Review**: Manually review and format the markdown (add images, fix equations).

## Phase 3: RAG Implementation (12-18 Hours)
1.  **Backend**: Set up a simple FastAPI server.
2.  **Vector DB**: Sign up for Qdrant Cloud or run locally with Docker.
3.  **Ingestion**: Write a script to read all `.md` files in `docs/`, chunk them, and upload to Qdrant.
4.  **Chat UI**: Add a "Ask AI" button in the Docusaurus navbar or a floating widget.

## Phase 4: Deployment & Polish (18-24 Hours)
1.  **GitHub Pages**: Configure `docusaurus.config.ts` for GitHub Pages.
    ```bash
    GIT_USER=<your-username> USE_SSH=true npm run deploy
    ```
2.  **UI Polish**: Update colors, fonts, and landing page to look professional.
3.  **Presentation**: Prepare a short demo video and slide deck.

## Tips for Success
*   **Focus on Quality over Quantity**: It's better to have 3 amazing chapters than 10 empty ones.
*   **Working Demo**: Ensure the RAG chatbot actually answers questions about the book.
*   **Visuals**: Use Mermaid diagrams and images to make the book engaging.
