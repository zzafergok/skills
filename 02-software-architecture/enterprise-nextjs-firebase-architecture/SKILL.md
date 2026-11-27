---
name: enterprise-nextjs-firebase-architecture
description: 'A comprehensive operational blueprint and architectural template for building scalable, enterprise-grade Next.js applications using Firebase, Edge-compatible custom JWT auth, Feature-Sliced Design, and a premium Tailwind CSS design system.'
---

# Enterprise Next.js + Firebase Architecture

This skill defines the complete architectural blueprint, design patterns, and operational standards derived from our highly successful enterprise stack. Use this document as the absolute source of truth when setting up a new project or refactoring an existing one, completely independent of any specific product domain.

---

## 1. Core Technology Stack

When generating or structuring a project, the following core technologies MUST be used:

### Required NPM Packages

```bash
npm install next react react-dom @tanstack/react-query @tanstack/react-query-devtools zustand axios tailwindcss framer-motion @radix-ui/react-icons lucide-react next-intl react-hook-form @hookform/resolvers zod firebase
```

- **Framework:** Next.js (App Router with Server Actions + API Routes).
- **Language:** TypeScript (Strict mode enabled).
- **Styling:** Tailwind CSS (v3/v4) + Radix UI primitives + Framer Motion.
- **State Management:** Zustand (for global/UI state) + `@tanstack/react-query` (for server state and data fetching).
- **Form / Validation:** React Hook Form + Zod resolvers.
- **Backend Services:** Firebase Client SDK (Firestore, Storage, Auth).
- **Localization:** `next-intl` (using cookie-based locales instead of URL mapping).

---

## 2. Folder Structure (Feature-Sliced Design)

The repository MUST follow a tightly regulated **Feature-Sliced Design (FSD)** approach to decouple business logic from generic UI components.

### Top-Level Structure

```text
/src
 ├── app/             # App Router pages and global layouts
 ├── components/      # Shared, domain-agnostic UI (e.g., Button, Modal, Radix wrappers)
 ├── constant/        # App-wide constants
 ├── features/        # Business logic separated by domain/feature
 ├── hooks/           # Global React hooks
 ├── i18n/            # Localization logic & setup
 ├── lib/             # Global utility functions, configs, wrappers (e.g., api, firebase)
 ├── providers/       # Global context providers (ThemeProvider, QueryProvider, etc.)
 ├── store/           # Global Zustand store implementations
 ├── styles/          # globals.css and Tailwind base
 └── types/           # Global TypeScript definitions
```

### Feature Architecture (`src/features/*`)

Every discrete domain in the application MUST live in its own feature folder and should expose a clear API. For example, `src/features/kanban/`:

```text
/src/features/[feature-name]/
 ├── components/      # UI pieces strictly related to this feature
 ├── context/         # Feature-specific context
 ├── hooks/           # Hooks handling logic/mutations for this feature
 ├── lib/             # Feature-specific heavy logic or parsers
 ├── services/        # Direct API logic for this feature
 └── utils/           # Feature-level helpers
```

---

## 3. The Authentication Strategy (Edge vs Node.js)

Authentication verification differs based on the target runtime environment. The skill supports both approaches depending on whether strict Edge runtime compatibility is required.

### Approach A: Edge-Compatible Custom JWT Flow (Without `firebase-admin`)

If deploying strictly to Vercel's Edge Runtime (as seen in `arcly`), you **cannot** use `firebase-admin` natively because it relies on Node.js core modules. Instead, implement a **Custom JWT Verification Flow**:

1.  **Fast Session Verification (`getUidFromSessionFast`)**: Fast check reading the `session` cookie JWT payload dynamically without heavy cryptographic key fetching. Used in `middleware.ts` solely for page routing logic.
2.  **Strict Security Verification (`getUidFromSession` & `verifySignature`)**: Fully fetches Google's JWKS (from `https://www.googleapis.com/service_accounts/v1/jwk/securetoken@system.gserviceaccount.com`), implements Edge-safe cryptographic signature validation using `crypto.subtle`.
3.  **API Wrapper (`withAuth`)**: Every protected Next.js API route MUST be wrapped in `withAuth` to automatically decode, verify the signature, and inject `uid`.

### Approach B: Standard Flow (With `firebase-admin`)

If you are using the standard Next.js Node.js runtime (or deploying to standard environments like Docker/Cloud Run), initializing and using `firebase-admin` is the cleanest, most officially supported approach.

**1. Secure Initialization (`src/lib/firebase-admin.ts`):**

```typescript
import * as admin from 'firebase-admin';

if (!admin.apps.length) {
  admin.initializeApp({
    credential: admin.credential.cert({
      projectId: process.env.FIREBASE_PROJECT_ID,
      clientEmail: process.env.FIREBASE_CLIENT_EMAIL,
      privateKey: process.env.FIREBASE_PRIVATE_KEY?.replace(/\\n/g, '\n'),
    }),
  });
}

export const adminAuth = admin.auth();
export const adminDb = admin.firestore();
```

**2. Modern API Wrapper (`withAuth`):**

```typescript
import { NextRequest, NextResponse } from 'next/server';
import { adminAuth } from '@/lib/firebase-admin';

// Pattern for secure API routes
export async function withAuth(
  request: NextRequest,
  handler: (uid: string) => Promise<NextResponse | Response>,
) {
  const sessionCookie = request.cookies.get('session')?.value;
  if (!sessionCookie) {
    return NextResponse.json(
      { success: false, error: 'Unauthorized' },
      { status: 401 },
    );
  }

  try {
    const decodedClaims = await adminAuth.verifySessionCookie(
      sessionCookie,
      true,
    );
    return handler(decodedClaims.uid);
  } catch (error) {
    return NextResponse.json(
      { success: false, error: 'Unauthorized' },
      { status: 401 },
    );
  }
}
```

---

## 4. API, Interceptors & Data Fetching (React Query)

API calls must be handled systematically using **Axios**. Never dump `fetch` randomly across components.
Furthermore, all data fetching and mutation MUST be wrapped in **React Query** (`@tanstack/react-query`) hooks to handle caching, loading states, and retries.

### React Query + Axios Integration Pattern

Every API feature should have its own set of dedicated custom hooks inside `src/features/[feature-name]/hooks/`:

```typescript
import { useQuery, useMutation, useQueryClient } from '@tanstack/react-query';
import { api } from '@/lib/api';

export function useGetProjects() {
  return useQuery({
    queryKey: ['projects'],
    queryFn: async () => {
      const response = await api.get('/api/projects');
      return response.data;
    },
  });
}

// Ensure you invalidate the query cache on mutation success
export function useCreateProject() {
  const queryClient = useQueryClient();
  return useMutation({
    mutationFn: async (payload: { title: string }) => {
      const response = await api.post('/api/projects', payload);
      return response.data;
    },
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ['projects'] });
    },
  });
}
```

### Interceptor Implementation (`src/lib/api.ts`):

1.  **Request Timing:** Inject a timestamp into `config.__monitoringStartedAt` in the `request` interceptor.
2.  **Monitoring / Logging:** In the `response` and `error` interceptors, calculate the request duration and send it to an internal monitoring route (`/api/monitoring/client`) if the request fails OR if it takes longer than 2000ms.
3.  **Stream Error Handling:** Next.js streams can fail. The interceptor MUST check if `responseType === 'stream'` and gracefully drain the reader to parse JSON errors.
4.  **Global Toasts:** Except for specific handled errors (e.g., `RATE_LIMIT`), automatically trigger a global UX toast via Radix UI when an error is caught.

---

## 5. Security Rules (Firestore)

Role-based access is managed at the database level, avoiding back-end heavy code.

**`firestore.rules` Standards:**

1.  **Authentication Gateway:** Wrap rules with basic `isAuthenticated()` helpers.
2.  **Ownership Verification:** Use deep document checks like `request.auth.uid == userId` for profiles.
3.  **Role/Member Checking:** If a collection relies on shared access (e.g., typical SaaS projects), the document must contain a `memberIds` array.
    - `allow read, update: if isAuthenticated() && request.auth.uid in resource.data.memberIds;`
4.  **Strict Validation:** Public-facing submissions (e.g., waitlists) should strictly validate field schemas (`hasOnly()`, type checks, size checks) and only permit `create`, never `read` or `update`.

---

## 6. Premium UI, Theming & Color Configuration (Design Language)

A defining characteristic of these projects is an ultra-premium, dark-mode heavy, glassmorphic aesthetic described as **Tech but Elegant**. It avoids basic generic interfaces and acts as a high-end Next-Gen SaaS template.

### 1. Ultra-Premium Custom HSL System (`tailwind.config.mjs`)

Avoid flat colors at all costs. Set up a deep, atmospheric HSL token system:

**Example Implementation (`src/app/globals.css`):**

```css
@layer base {
  :root {
    /* Base DEFAULT variables that switch in dark mode */
    --void-black: 38 30% 96%; /* near-black → warm cream in light mode */
    --obsidian: 36 20% 91%;
    --arcly-blue: 240 100% 58%;

    /* Fixed absolute scale (does not shift with theme) */
    --void-black-50: 0 0% 97%;
    --void-black-500: 0 0% 2%;
    --void-black-900: 0 0% 0.6%;
    --void-black-950: 0 0% 0.3%;

    --linen-50: 40 40% 99%;
    --linen-900: 18 7% 17%;
  }

  .dark {
    /* In dark mode, DEFAULT overrides point to dark scales */
    --void-black: 0 0% 2%;
    --obsidian: 240 6.2% 6.3%;
  }
}
```

**Example Mapping (`tailwind.config.mjs`):**

```javascript
theme: {
  colors: {
    'void-black': {
      50: 'hsl(var(--void-black-50))',
      500: 'hsl(var(--void-black-500))',
      900: 'hsl(var(--void-black-900))',
      950: 'hsl(var(--void-black-950))',
      DEFAULT: 'hsl(var(--void-black))',
    },
    // ... mapped for obsidian, linen, parchment, etc.
  }
}
```

- **Dark Mode (Brutalist Names):** Uses `void-black`, `obsidian`, `gunmetal`, `titanium`, and `ash`. This provides an industrial, heavy, "space or hardware" feel distinguishing it from generic dark modes.
- **Light Mode (Soft Names):** Uses `linen`, `parchment`, `sandstone`, and `ink` (for text). This creates a soothing, paper-texture aesthetic instead of harsh whites.
- **Brand/Feedback:** Semantic tokens explicitly mapped, e.g., `arcly-blue` (or `brand-primary`), `signal-green`, and `alert-red`.

### 2. Typography Strategy

- **Display Font:** `Space Grotesk` (via `var(--font-space-grotesk)`). Used strictly for headings and hero sections to evoke a wide, retro-futuristic, tech-savvy mood.
- **Mono Font:** `JetBrains Mono`. Used in data-dense components (tables, kanban boards, code) to give a distinctly professional, developer-centric vibe.

### 3. Glassmorphism & Depth

The design relies on "layered depth" rather than flat panels.

- **Glass Effects:** Utilize the `.glass-effect` utility combining a low-opacity HSLA background with `backdrop-filter: blur(10px)` and subtle borders.
- **Shadows & Glows:** Extended box-shadows like `primary-lg` or intense `.shadow-glow` (`0 0 20px hsla(...)`) to provide a neon-like premium light bleed behind active elements.
- **Gradients:** Buttons (`.btn-primary`) and headers (`.text-gradient`) frequently utilize linear gradients to maintain a polished software feel.

### 4. Micro-Animations (Framer Motion + Tailwind)

UI interactions should feel completely fluid. Integrate keyframes heavily in `tailwind.config.mjs`:

- Use `fade-in`, `slide-in`, `slide-up`, and `scale-in` for modal and panel mounts.
- Use smooth `shimmer` animations for all loading states.
- Ensure all interactive elements dynamically react (e.g. `transform translateY(-2px)` and deeper shadows on hover) without sudden jumping.

---

## 7. Next.js Middleware & Localization

**`src/middleware.ts` Strategy:**

1.  **Bypass Assets Immediately:** Explicitly skip `/_next/`, static files, and `.xml`/`.txt`.
2.  **API Gatekeeping:** Explicitly verify `uid` logic. Non-authorized access to non-public `/api/...` should be intercepted with a basic `401` right at the edge.
3.  **Route Locking:** Redirect unauthenticated users hitting protected routes instantly to `/`.
4.  **Invisible i18n:** Avoid Next.js rewrites that prepend `/en` or `/tr` to URLs. Instead, read the `NEXT_LOCALE` cookie and aggressively inject the `X-NEXT-INTL-LOCALE` header for Server Components to react instantly to language changes while keeping URLs perfectly pristine.

---

## 8. Admin Dashboard Architecture (The Isolated App Model)

The administrative layer of the application MUST be physically and logically separated from the public/auth routes to guarantee security and a distinct visual hierarchy.

### 1. Isolated Route Group (`src/app/(admin)`)

Place all admin routes inside a dedicated Next.js route group (e.g., `(admin)`). This completely prevents layout overlap with the consumer-facing app.

- **Layout Restraints:** The `layout.tsx` for the admin panel applies a rigid, full-screen structure without native document scrolling: `h-screen w-full flex overflow-hidden`. Only the internal content area (`flex-1 overflow-y-auto`) scrolls.
- **Brutalist CLI Aesthetic:** The UI strictly uses `bg-void-black`, exact precision borders (`border-gunmetal`), dense data tables (`text-[10px] uppercase tracking-[0.3em]`), and completely omits consumer-fluff.

### 2. Edge-Safe Admin Verification (`requireAdminPageAccess`)

In `arcly`, we do not use `default Firebase Admin` to avoid Vercel Edge crashes.

- Server Components use a helper like `requireAdminPageAccess()` (via `src/lib/monitoring/admin-auth.ts`).
- This function:
  1. Reads the JWT `session` cookie.
  2. Extracts the `uid` natively.
  3. Uses a REST approach (e.g., `firestore-rest.ts`) to make an **Edge-safe API Call** directly to the `users` collection to retrieve the user's profile.
  4. Checks if the `profile.email` satisfies the admin authorization rule (`canAccessMonitoring`).
  5. Redirects immediately if unauthorized.

### 3. API Protection (`withAdminAuth`)

Backend mutations for the admin area are wrapped entirely in `withAdminAuth(request, handler)`. It runs the same Edge-safe profile extraction and blocks unauthorized API calls with an immediate `403` before executing the business logic.

---

## 9. State Management (Zustand Best Practices)

For global client-side state (auth, UI toggles), use Zustand. Arcly implements strict persistence patterns:

- **Middleware:** Always use `persist` for session-critical data.
- **Partialize:** Explicitly use `partialize` to strip out transient states (like `loading`) from `localStorage`, ensuring hydration doesn't freeze the app on reload.

## 10. Server-Side AI Streaming (SSE Architecture)

For AI-heavy applications, avoid bloated client-side AI SDKs. Use a centralized server-side SSE approach:

- **Unified Streams (`src/lib/ai-stream.ts`)**: Create a single abstraction `createAIStreamingResponse` that generates a `ReadableStream` emitting standard Server-Sent Events (`data: {"type": "thinking", ...}\n\n`).
- **Provider Agnostic**: The abstraction should internally handle `@anthropic-ai/sdk`, `@google/genai`, and manual `OpenRouter` streams, translating their unique stream chunks into the universal SSE format.
- **Telemetry**: Stream duration and time-to-first-byte (TTFB) should be captured natively and pushed to the monitoring store.

---

### Executing This Skill

Whenever a user asks you to implement an architecture, set up a new project, create an interceptor, fix edge-auth issues, or establish a design system: **Consult this file first.** Ensure that whatever code you write perfectly matches these patterns—from the way we intercept Axios streams to the exact syntax used for checking Firebase session cookies without the admin SDK.
