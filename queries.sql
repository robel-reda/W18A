-- W18A: Table Relationships
-- Database: blog_w18a

-- QUERY 1: Find bloggers created after 2020-01-01
SELECT *
FROM blogger
WHERE created_at > '2020-01-01';


-- QUERY 2: Change passwords from pass to bad_password
UPDATE blogger
SET password = 'bad_password'
WHERE password = 'pass';


-- QUERY 3: Get blog posts and their authors
SELECT
    blog_post.content,
    blog_post.title,
    blogger.username
FROM blog_post
JOIN blogger
ON blog_post.blogger_id = blogger.id;


-- QUERY 4: Get comments, post titles and commenter usernames
SELECT
    blog_post_comment.content,
    blog_post.title,
    blogger.username
FROM blog_post_comment
JOIN blogger
ON blog_post_comment.blogger_id = blogger.id
JOIN blog_post
ON blog_post_comment.blog_post_id = blog_post.id;


-- BONUS 1: Delete comments containing 'delete me'
DELETE FROM blog_post_comment
WHERE content LIKE '%delete me%';


-- BONUS 2: Find posts with three or more comments
SELECT
    blog_post.content,
    blog_post.title,
    blogger.username
FROM blog_post
JOIN blogger
ON blog_post.blogger_id = blogger.id
JOIN blog_post_comment
ON blog_post.id = blog_post_comment.blog_post_id
GROUP BY
    blog_post.id,
    blog_post.content,
    blog_post.title,
    blogger.username
HAVING COUNT(blog_post_comment.id) >= 3;