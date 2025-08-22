High-Level Goal

The goal is to create a robust authentication system where:

1. A user logs in and receives a short-lived Access Token and a long-lived Refresh Token.
2. The Access Token is used to authorize API requests.
3. When the Access Token expires, the client transparently uses the Refresh Token to get a new one
   without forcing the user to log in again.
4. Logging out invalidates the Refresh Token on the server, ensuring a secure session termination.

---

The Plan

I'll break this down into two main parts: Backend (Server) and Frontend (Client).

Part 1: Backend Implementation (`/server`)

The server needs to handle the logic for creating, managing, and refreshing tokens.

Step 1: Update Token Generation Logic

-   I will modify src/utils/generateToken.ts to create two functions:
    -   generateAccessToken(user): Creates a JWT with a short expiry (e.g., 15 minutes).
    -   generateRefreshToken(user): Creates a JWT with a long expiry (e.g., 7 days).

Step 2: Enhance Login Flow

-   In src/services/AuthService.ts, I will update the login method to:
    1. Generate both an access token and a refresh token.
    2. Securely store a hash of the refresh token in the new refreshToken column for the user in
       the database.
    3. Return the accessToken in the JSON response.
    4. Return the refreshToken in a secure, httpOnly cookie to prevent XSS attacks.

Step 3: Create a New Refresh Token Endpoint

-   I will add a new endpoint, POST /auth/refresh, in src/controllers/AuthController.ts.
-   The corresponding service method in AuthService.ts will:
    1. Extract the refresh token from the incoming httpOnly cookie.
    2. Verify the token's signature and expiry.
    3. Find the user associated with the token and compare the received token with the hashed one
       stored in the database.
    4. If everything is valid, generate and return a new access token. For added security, we can
       also implement refresh token rotation here.

Step 4: Create a Secure Logout Endpoint

-   I will create a POST /auth/logout endpoint.
-   The service logic will:
    1. Clear the refreshToken field for the user in the database.
    2. Instruct the client to clear the httpOnly cookie containing the refresh token.

Part 2: Frontend Implementation (`/client`)

The client needs to handle token storage and the refresh mechanism gracefully.

Step 1: API Layer with Interceptors

-   The most robust way to handle this is with an API interceptor (e.g., using axios). I will modify
    your useFetch.ts hook or create a dedicated API client module.
-   The interceptor will:
    1. Attach the accessToken from memory/state to the header of every outgoing request.
    2. On receiving a 401 Unauthorized response, it will automatically and silently call the POST
       /auth/refresh endpoint on the backend.
    3. If the refresh is successful, it will update the accessToken in the application's state.
    4. It will then retry the original failed request with the new token.
    5. If the refresh fails (e.g., the refresh token is also expired or invalid), it will log the
       user out.

Step 2: Update State Management

-   I will update src/contexts/AuthContext.tsx to:
    1. Store the accessToken and user information in the context's state. The refresh token will
       be handled automatically by the browser's cookies, so the app doesn't need to touch it.
    2. Provide login and logout functions that interact with the backend API.

Step 3: Update Login and Logout UI

-   The LoginForm.tsx will call the login function from the AuthContext and, on success, redirect
    the user.
-   A logout button will call the logout function, which will hit the POST /auth/logout backend
    endpoint to invalidate the session securely.

---

This plan ensures a secure and seamless authentication experience. The backend is the source of
truth, and the frontend is designed to handle token expiration without disrupting the user.

Would you like me to start implementing this plan, beginning with the backend changes?
