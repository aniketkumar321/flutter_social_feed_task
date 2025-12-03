## flutter_social_feed_task

Mini social feed app built in Flutter for the machine assignment.

### Tech stack

- **State management**: GetX (controllers, routing, simple reactivity)
- **Networking**: `http` with a small `ApiService` wrapper
- **Offline cache**: `sqflite` + `path_provider`
- **Local session**: `shared_preferences`
- **Connectivity**: `connectivity_plus`

### Features

- **Login**
  - Static credentials: `test@user.com` / `123456`
  - Session persisted via `SharedPreferences` so the user stays logged in after restart
- **Home feed**
  - Posts from `https://jsonplaceholder.typicode.com/posts`
  - User name resolved from `/users/:id` and displayed with each post
  - Local like toggle per post
  - Comment count mocked on the model
  - Infinite scroll with lazy loading
  - Pull-to-refresh on the list
  - Basic error state with retry
- **Post details**
  - Full post body
  - Comments from `/comments?postId=:id`
  - Ability to append a new comment locally
- **Offline mode**
  - Posts cached to SQLite
  - When offline, cached posts are shown
  - On reconnection, the feed refreshes automatically
- **Theming**
  - Light and dark themes using Material 3

### Folder structure

- `core/`
  - `routes/` – route names used by GetX
  - `theme/` – light/dark theme configuration
- `data/`
  - `models/` – plain models for posts, users, comments
  - `services/` – API service for JSONPlaceholder
  - `db/` – SQLite helper for caching posts
  - `repositories/` – data access layer used by controllers
- `modules/`
  - `auth/` – login screen and `AuthController`
  - `feed/` – home feed screen and `FeedController`
  - `post_detail/` – post detail screen and `PostDetailController`

Presentation (widgets) and business logic (controllers, repository) are kept separate to make the feature easy to extend.

### Running the app

1. Install Flutter (stable) and set up a device or emulator.
2. From the project root:

   ```bash
   flutter pub get
   flutter run
   ```

3. Log in with:

   - Email: `test@user.com`
   - Password: `123456`

The app targets mobile first but runs on other Flutter platforms as well.*** End Patch```} -->
     */}
