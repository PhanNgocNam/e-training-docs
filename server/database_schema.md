## Table: tbl_course_access

-   **id**: bigint, primary key
-   **course_id**: bigint, foreign key → tbl_courses(id)
-   **user_id**: bigint, foreign key → tbl_users(id)
-   **role_id**: int, foreign key → tbl_roles(id)
-   **access_type**: nvarchar(10)
-   **granted_by**: bigint, foreign key → tbl_users(id)
-   **granted_at**: datetime2
-   **expires_at**: datetime2
-   **Indexes**:
    -   `UK_course_access_course_user` on (course_id, user_id)
    -   `IX_tbl_course_access_course_user` on (course_id, user_id)
    -   `IX_tbl_course_access_course_role` on (course_id, role_id)
    -   `IX_tbl_course_access_expires` on (expires_at)

## Table: tbl_course_feedback

-   **id**: bigint, primary key
-   **user_id**: bigint, foreign key → tbl_users(id)
-   **course_id**: bigint, foreign key → tbl_courses(id)
-   **rating**: tinyint
-   **comment**: nvarchar(-1)
-   **is_anonymous**: bit
-   **created_at**: datetime2
-   **updated_at**: datetime2
-   **Indexes**:
    -   `UK_course_feedback_user_course` on (user_id, course_id)
    -   `IX_tbl_course_feedback_course_rating` on (course_id, rating)
    -   `IX_tbl_course_feedback_created` on (created_at)

## Table: tbl_course_sections

-   **id**: bigint, primary key
-   **course_id**: bigint, foreign key → tbl_courses(id)
-   **title**: nvarchar(255)
-   **content**: nvarchar(-1)
-   **video_url**: nvarchar(500)
-   **order_index**: int
-   **duration_minutes**: int
-   **is_active**: bit
-   **created_at**: datetime2
-   **updated_at**: datetime2
-   **Indexes**:
    -   `IX_tbl_course_sections_course_order` on (course_id, order_index)
    -   `IX_tbl_course_sections_active` on (is_active)

## Table: tbl_courses

-   **id**: bigint, primary key
-   **title**: nvarchar(255)
-   **description**: nvarchar(-1)
-   **topic_id**: int, foreign key → tbl_topics(id)
-   **content**: nvarchar(-1)
-   **thumbnail**: nvarchar(255)
-   **duration_minutes**: int
-   **difficulty_level**: nvarchar(20)
-   **is_active**: bit
-   **created_at**: datetime2
-   **updated_at**: datetime2
-   **Indexes**:
    -   `IX_tbl_courses_topic` on (topic_id)
    -   `IX_tbl_courses_active` on (is_active)
    -   `IX_tbl_courses_difficulty` on (difficulty_level)

## Table: tbl_permissions

-   **id**: int, primary key
-   **name**: nvarchar(100)
-   **resource**: nvarchar(50)
-   **action**: nvarchar(50)
-   **description**: nvarchar(-1)
-   **created_at**: datetime2
-   **Indexes**:
    -   `UQ__tbl_perm__72E12F1B6C68808B` on (name)
    -   `IX_tbl_permissions_resource_action` on (resource, action)

## Table: tbl_role_permissions

-   **role_id**: int, primary key, foreign key → tbl_roles(id)
-   **permission_id**: int, primary key, foreign key → tbl_permissions(id)
-   **granted_at**: datetime2

## Table: tbl_roles

-   **id**: int, primary key
-   **name**: nvarchar(50)
-   **display_name**: nvarchar(100)
-   **description**: nvarchar(-1)
-   **is_active**: bit
-   **created_at**: datetime2
-   **updated_at**: datetime2
-   **Indexes**:
    -   `UQ__tbl_role__72E12F1B0CC0F98D` on (name)

## Table: tbl_support_requests

-   **id**: bigint, primary key
-   **user_id**: bigint, foreign key → tbl_users(id)
-   **course_id**: bigint, foreign key → tbl_courses(id)
-   **subject**: nvarchar(255)
-   **description**: nvarchar(-1)
-   **status**: nvarchar(20)
-   **priority**: nvarchar(10)
-   **support_email**: nvarchar(255)
-   **assigned_to**: bigint, foreign key → tbl_users(id)
-   **created_at**: datetime2
-   **updated_at**: datetime2
-   **resolved_at**: datetime2
-   **Indexes**:
    -   `IX_tbl_support_requests_user` on (user_id)
    -   `IX_tbl_support_requests_status` on (status)
    -   `IX_tbl_support_requests_priority` on (priority)
    -   `IX_tbl_support_requests_created` on (created_at)
    -   `IX_tbl_support_requests_assigned` on (assigned_to)
    -   `IX_tbl_support_requests_status_priority` on (status, priority)

## Table: tbl_topics

-   **id**: int, primary key
-   **name**: nvarchar(100)
-   **description**: nvarchar(-1)
-   **icon**: nvarchar(255)
-   **is_active**: bit
-   **created_at**: datetime2
-   **updated_at**: datetime2
-   **Indexes**:
    -   `IX_tbl_topics_active` on (is_active)

## Table: tbl_user_course_progress

-   **id**: bigint, primary key
-   **user_id**: bigint, foreign key → tbl_users(id)
-   **course_id**: bigint, foreign key → tbl_courses(id)
-   **current_section_id**: bigint, foreign key → tbl_course_sections(id)
-   **completion_percentage**: decimal
-   **time_spent_minutes**: int
-   **last_accessed_at**: datetime2
-   **started_at**: datetime2
-   **completed_at**: datetime2
-   **is_completed**: bit
-   **Indexes**:
    -   `UK_user_course_progress_user_course` on (user_id, course_id)
    -   `IX_tbl_user_course_progress_user` on (user_id)
    -   `IX_tbl_user_course_progress_course` on (course_id)
    -   `IX_tbl_user_course_progress_completed` on (is_completed)
    -   `IX_tbl_user_course_progress_last_accessed` on (last_accessed_at)
    -   `IX_tbl_user_course_progress_completion` on (completion_percentage)

## Table: tbl_user_interests

-   **id**: bigint, primary key
-   **user_id**: bigint, foreign key → tbl_users(id)
-   **topic_id**: int, foreign key → tbl_topics(id)
-   **selected_at**: datetime2
-   **Indexes**:
    -   `UK_user_interests_user_topic` on (user_id, topic_id)
    -   `IX_tbl_user_interests_user` on (user_id)

## Table: tbl_users

-   **id**: bigint, primary key
-   **email**: nvarchar(255)
-   **password_hash**: nvarchar(255)
-   **role_id**: int, foreign key → tbl_roles(id)
-   **domain**: nvarchar(100)
-   **customer_account**: nvarchar(100)
-   **first_login**: bit
-   **survey_completed**: bit
-   **is_active**: bit
-   **created_at**: datetime2
-   **updated_at**: datetime2
-   **Indexes**:
    -   `UQ__tbl_user__AB6E61649D9B2A49` on (email)
    -   `IX_tbl_users_email` on (email)
    -   `IX_tbl_users_role` on (role_id)
    -   `IX_tbl_users_domain` on (domain)
    -   `IX_tbl_users_club_account` on (customer_account)
