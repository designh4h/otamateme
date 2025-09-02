# Micro-SaaS Development Task: Ad Quality Report Automation Service

## Objective

Develop a modern, scalable micro-SaaS platform for automating ad quality report generation for listings on platforms like Airbnb, Vrbo, Expedia, Booking, and similar services. The service should be fully functional locally with a clear path to server deployment, leveraging a consistent design system, AI-driven automation, and a robust tech stack.

## Tech Stack Requirements

1. **Backend**:
   - Supabase (fully configured locally with Supabase Studio for database management, authentication, and APIs).
   - Node.js for server-side logic (if needed outside Supabase).

2. **Frontend**:
   - Vue 3 for reactive, component-based UI.
   - Tailwind CSS v4 for styling.
   - shadcn CLI 3.0 for component management with namespaced registries (`@acme/button`, `@internal/auth-system`).
   - MCP (Multi-Component Platform) server for shadcn (`npx shadcn registry:mcp`).

3. **Automation**:
   - n8n for workflow automation.
   - n8n MCP for enhanced automation capabilities (`npx n8n-mcp`).

4. **AI Integration**:
   - Cursor AI agents to automate:
     - Documentation updates (e.g., Changelog).
     - Maintaining a consistent design system.
     - Quality assurance (QA) for code and UI.
     - Automated testing and validation.

5. **Deployment**:
   - Local setup for easy development on localhost.
   - Ready for deployment to a cloud server (e.g., Vercel, Netlify, or Supabase hosting).

## Service Features

### 1.Core Features:

- Professional landing page showcasing your service
- Project management dashboard for organizing clients and listings
- Client and property management system
- Listing URL tracking and organization
- Report generation and display interface
- Shareable report pages for clients
### 1.Design Approach:

- Award-winning, sophisticated UI with premium aesthetics
- Modern color palette with rich blues and elegant grays
- Smooth animations and responsive mobile-first design
- Professional typography and luxurious spacing

### 3. Authentication System
- Fully integrated with Supabase Auth for user management (sign-up, login, password reset, etc.).
- Support for email/password and OAuth providers (Google, etc.).
- Accessible via Supabase Studio for admin management.
- Uses shadcn CLI 3.0's `@internal/auth-system` for UI components.

### 4. User Dashboard
- **Profile Management**: Users can view and edit their profile details.
- **Project Management**:
  - Create, edit, and delete projects.
  - Each project represents a client and their associated listings.
- Built with Vue 3, Tailwind CSS, and shadcn components (e.g., `@acme/button` for consistent buttons).

### 5. Project Workflow
- **Client Addition**: Add client details (name, contact, etc.).
- **Object Addition**: Add properties/objects (e.g., rental homes, apartments).
- **Listing URLs**: Input URLs for listings on platforms like Airbnb, Vrbo, Expedia, Booking, etc.
- Managed via a clean, intuitive UI with shadcn components.

### 6. Listing Processing
- **n8n Workflow**:
  - Automate scraping of listing pages from provided URLs.
  - Process data using an AI agent (via Cursor) to analyze ad quality (e.g., description quality, image usage, pricing competitiveness).
  - Store processed data in Supabase.
- **Integration**: n8n MCP (`npx n8n-mcp`) for enhanced automation and scalability.

### 7. Report Generation and Display
- **Dashboard Reports**:
  - Display reports for each listing in a dedicated tab within the project.
  - Allow manual editing of reports by users.
  - Generate a shareable link to a standalone report page for clients.
- **UI**: Use shadcn components for tables, cards, and tabs to ensure a consistent, modern design.
- **Data Storage**: Store report data in Supabase for scalability and retrieval.

### 8. Extensibility
- Design the architecture to support future features (e.g., advanced analytics, integrations with more platforms).
- Modular codebase with clear separation of concerns (Vue components, Supabase queries, n8n workflows).
- Use shadcn CLI 3.0’s namespaced registries to allow easy addition of new components.

## Design System Requirements
- **Consistency**: All UI components must adhere to a single, modern, and professional design system.
- **Configuration**: Managed centrally via shadcn CLI 3.0’s `components.json` with Tailwind CSS v4.
- **Style**: Use shadcn’s `new-york` style for smaller buttons, shadowed cards, and Radix Icons.
- **Customization**:
  - Leverage Tailwind CSS v4’s `@theme` directive for theming.
  - Use OKLCH colors for modern color management.
  - Ensure components are reusable and customizable via shadcn registries (`@acme/*`, `@internal/*`).
- **Non-Typical Design**: Avoid generic templates; aim for a strict, professional, yet unique aesthetic.

## Development Guidelines
1. **Local Setup**:
   - Supabase must be fully configured locally with a running instance and Supabase Studio accessible.
   - Use `docker-compose` for local Supabase and n8n setup.
   - Frontend should run on `localhost:3000` (Vue 3 with Vite).
   - Ensure all dependencies (Vue, Tailwind, shadcn, n8n) are installed and configured via CLI commands.

2. **shadcn CLI Setup**:
   - Initialize with `pnpm dlx shadcn init`.
   - Configure `components.json` for Vue 3 and Tailwind v4:
     ```json
     {
       "style": "new-york",
       "tailwind": {
         "config": "tailwind.config.ts",
         "css": "src/assets/globals.css",
         "baseColor": "zinc",
         "cssVariables": true
       },
       "aliases": {
         "components": "@/components",
         "utils": "@/lib/utils",
         "ui": "@/components/ui",
         "lib": "@/lib",
         "hooks": "@/hooks"
       },
       "registries": {
         "@acme": "https://acme.com/r/{name}.json",
         "@internal": {
           "url": "https://registry.company.com/{name}",
           "headers": {
             "Authorization": "Bearer ${REGISTRY_TOKEN}"
           }
         }
       }
     }
     ```
   - Install components: `pnpm dlx shadcn add @acme/button @internal/auth-system`.

3. **n8n Setup**:
   - Initialize n8n locally with `npx n8n`.
   - Enable MCP with `npx n8n-mcp`.
   - Create workflows for scraping listing URLs and processing with AI agents.

4. **Cursor AI Integration**:
   - Configure Cursor AI agents for:
     - Auto-generating and updating documentation/Changelog.
     - Ensuring design system consistency (e.g., linting Tailwind classes, validating shadcn components).
     - Running QA tests (unit tests for Vue components, API tests for Supabase, workflow tests for n8n).
   - Use Cursor to generate initial code scaffolding and refine components.

5. **Deployment Readiness**:
   - Ensure the app can be deployed to a cloud provider (e.g., Vercel for frontend, Supabase for backend, n8n cloud for workflows).
   - Provide a `README.md` with clear instructions for local setup and deployment.

## Deliverables
1. **Codebase**:
   - Vue 3 frontend with Tailwind CSS v4 and shadcn CLI 3.0 components.
   - Supabase backend with full authentication and database schema.
   - n8n workflows for listing processing and AI integration.
2. **Documentation**:
   - `README.md` with setup and deployment instructions.
   - Auto-generated Changelog using Cursor AI.
3. **Design System**:
   - Centralized in `components.json` with shadcn CLI 3.0.
   - Consistent, modern, and unique UI across all components.
4. **AI Automation**:
   - Cursor AI scripts for documentation, QA, and design system maintenance.
5. **Testing**:
   - Unit tests for Vue components.
   - Integration tests for Supabase APIs and n8n workflows.

## Success Criteria
- The service runs seamlessly on localhost with a single command (e.g., `docker-compose up` and `npm run dev`).
- All features (landing page, auth, dashboard, project management, report generation) are fully functional.
- The design is modern, professional, and consistent, with a unique aesthetic.
- The codebase is modular and extensible for future enhancements.
- AI agents automate documentation, QA, and design system maintenance.
- Deployment instructions are clear and tested.